class Misc
  require_relative 'structure'

  def initialize config
    @routes = config['application']['functions']
    @database = config['application']['database']
    @application = config['name']
    @info = config['info']
    @description = config['description']
    @path = './' + @application + '/'
    @functions = config['application']['functions']
    create_structure
  end

  def install_package
    Dependency::GENERAL.each do |dependency|
      $packages << dependency
    end
    puts "\n    Installing packages:"
    Dir.chdir @application
    $packages.each do |package|
      `npm i #{package} &> /dev/null`
      print "\t" + package + "... "
      if $? == 0
        puts "\e[32mOK\e[0m"
      else
        puts "\e[31mError\e[0m"
      end
    end
    Dir.chdir '..'
  end

  def create_app
    print "    Creating app.js... "
    template = File.open Skeleton::Misc::APP do |file|
      file.read
    end

    bits = []
    case @database
    when 'mongodb'
      bit = File.open Bit::MONGODB do |file|
        file.read
      end
      bits << bit
    end
    @routes.each do |x|
      case x
      when 'auth', 'register'
        bit = File.open Bit::AUTH do |file|
          file.read
        end
        bits << bit
      end
    end
    routes = @routes
    format = ERB.new template
    File.open @path + 'app.js', 'w' do |file|
      file.write format.result(binding)
    end
    puts "\e[32mOK\e[0m"
  end

  def create_package
    print "    Creating package.json... "
    template = File.open Skeleton::Misc::PACKAGE do |file|
      file.read
    end
    
    format = ERB.new template
    name = @application
    description = @description
    
    File.open @path + 'package.json', 'w' do |file|
      file.write format.result(binding)
    end
    puts "\e[32mOK\e[0m"
  end

  def create_env
    print "\n    Creating .env... "
    begin
      File.open @path + '.env', 'w' do |env|
        @info.each_pair do |key, val| 
          if val.class == String
            env.write key.upcase + "=\"" + val + "\"\n"
          else
            env.write key.upcase + "=" + val.to_s + "\n"
          end
        end
        if(@routes.include?('auth') || @routes.include?('register'))
          key = ""

          32.times do ||
            if rand(1..10) > 5  
              key += rand(65..90).chr
            else
              key += rand(97..122).chr
            end
          end
          env.write "SESSION_SECRET=\"#{key}\""
        end
      end

      puts "\e[32mOK\e[0m"
      true
    rescue => e
      puts e
      false
    end
  end

  def create_structure
    puts "    Creating structure:"
    print "\t/" + @application + "... "
    unless Dir.exist? @application
      Dir.mkdir @application
      puts "\e[32mOK\e[0m"
      dir_list = Tree::constants
      dir_list.each do |dir|
        dir = Tree.const_get(dir)
        print "\t  " + dir + "... "
        check = generate_directory dir
        if check
          puts "\e[32mOK\e[0m"
        else
          puts "\e[31mError\e[0m"
        end
      end
    else
      puts "\e[31mError\e[0m" 
    end
  end

  def generate_directory dir
    unless Dir.exist? @application + dir
      Dir.mkdir @application + dir
      return true
    end
    false
  end
end
