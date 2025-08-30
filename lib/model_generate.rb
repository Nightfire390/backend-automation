class Model
  require 'erb'
  require 'json'
  require_relative 'structure'
  
  @@template = Skeleton::Model::MONGODB
  
  def initialize config
    @application = config['name']
    @config = config['database']
    @path = "./" + @application + Tree::MODEL

    puts "\n    Creating models:"
    
    case config['application']['database']
    when 'mongodb'
      @config.each do |key, val|
        name = key
        schema = JSON::pretty_generate val
        print "\t" + name + "... "
        mongo_model name, schema
      end
      $packages << 'mongoose'
    end
  end

  private
  def mongo_model name, schema
    template = File::open @@template do |x|
      x.read
    end 
    format = ERB::new template
    name = name
    schema = schema
    File::open @path + "/" + name + "Schema.js", "w" do |x|
      x.write format.result(binding)
    end
    puts "\e[32mOK\e[0m"
  end
end
