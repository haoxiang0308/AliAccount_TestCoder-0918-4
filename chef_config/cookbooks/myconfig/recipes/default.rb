# Recipe to generate a configuration file using a template and save it with a random name

# Generate a random filename
random_string = (0...8).map { ('a'..'z').to_a[rand(26)] }.join
config_filename = "/workspace/#{random_string}.conf"

# Use template resource to generate the configuration file
template config_filename do
  source 'config.erb'
  variables(
    :database_host => 'localhost',
    :database_port => 5432,
    :app_name => 'MyApplication',
    :debug_mode => true
  )
  action :create
end

puts "Configuration file created at: #{config_filename}"