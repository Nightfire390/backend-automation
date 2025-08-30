class Service
  require 'erb'
  require_relative 'structure'
  
  def initialize config
    @info = config['info']
    @application = config['name']
    @path = './' + @application + '/service/'
    puts "\n    Integrating services:"
    email #temp
  end

  def email
    print "\temail... "
    template = File::open Skeleton::Service::EMAIL do |x|
      x.read
    end
    format = ERB::new template
    
    smtp_host = @info['smtp_host']
    File::open @path + 'e-mail.js', 'w' do |x| 
      x.write format.result(binding) 
    end
    puts "\e[32mOK\e[0m"
    $packages << 'nodemailer'
  end
end
