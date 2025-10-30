# Receita Chef para gerar arquivo de configuração com nome aleatório
require 'securerandom'

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

template random_filename do
  source 'config.erb'
  variables(
    database_host: 'localhost',
    database_port: 5432,
    database_name: 'myapp',
    server_port: 8080,
    debug_mode: true,
    app_name: 'Chef Config Example',
    version: '1.0.0'
  )
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Exibindo o nome do arquivo gerado
ruby_block 'show_random_filename' do
  block do
    puts "Arquivo de configuração gerado: #{random_filename}"
  end
  action :run
end