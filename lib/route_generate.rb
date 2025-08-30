class Route
  require 'erb'
  require_relative 'structure'
  
  def initialize config 
    @application = config['name']
    @database = config['database']
    @routes = config['application']['functions']
    @path = './' + @application + Tree::ROUTE
    puts "\n    Creating routes:"
    @routes.each do |route|
      case route
      when 'auth'
        print "\tauth... "
        result = authenticate @database['user'], 'auth'
        if result
          puts "\e[32mOK\e[0m"
        else
          puts "\e[31mError\e[0m" 
        end
      when 'register'
        print "\tregister... "
        result = authenticate @database['user'], 'register'
        if result
          puts "\e[32mOK\e[0m"
        else
          puts "\e[31mError\e[0m"
        end
      when 'product'
        print "\tproduct... "
        result = product_list
        if result
          puts "\e[32mOK\e[0m"
        else
          puts "\e[31mError\e[0m"
        end
      end
    end
  end
  def authenticate schema, type
    begin
      Dependency::AUTHENTICATE.each do |x|
        $packages << x
      end
      template = File::open Skeleton::Route::AUTHENTICATE do |file|
        file.read
      end
      format = ERB::new template
      fields = schema.map do |key, val|
        key
      end
      File::open @path + '/' + type + '.js', 'w' do |file|
        file.write format.result(binding)
      end
      true
    rescue => e
      false
    end
  end
  def product_list
    begin
      template = File::open Skeleton::Route::PRODUCT_LIST do |file|
        file.read
      end
      File::open @path + '/product.js', 'w' do |file|
        file.write template
      end
      true
    rescue => e
      p e
      false
    end
  end
end
