require 'json'
require_relative 'lib/model_generate'
require_relative 'lib/misc_generate'
require_relative 'lib/route_generate'
require_relative 'lib/service_generate'

$packages = []
$services = []

if ARGV.empty?
  puts "\e[1;31mError\e[0m: Configuration file missing."
  exit
end

begin
  config = File.open ARGV[0] do |x|
    JSON.parse x.read
  end
rescue Errno::ENOENT
  puts "\e[1;31mError\e[0m: File does not exist."
  exit
end

puts "Generating Projct: \e[1m" + config['name'] + "\e[0m"

misc = Misc.new config
Model.new config
Service.new config
Route.new config
misc.create_env
misc.create_package
misc.create_app
# misc.install_package

# Generate
puts "\nProject Completed!"
