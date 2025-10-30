#!/usr/bin/env ruby

# Simulação da execução do Chef para gerar arquivo de configuração com template
require 'erb'
require 'securerandom'
require 'fileutils'

# Dados que seriam passados para o template (variáveis do Chef)
template_variables = {
  database_host: 'localhost',
  database_port: 5432,
  database_name: 'myapp',
  server_port: 8080,
  debug_mode: true,
  app_name: 'Chef Config Example',
  version: '1.0.0'
}

# Lendo o template
template_content = File.read('/workspace/chef_config_example/templates/config.erb')

# Criando um novo objeto ERB com o conteúdo do template
erb_template = ERB.new(template_content)

# Definindo as variáveis como variáveis de instância para o template
template_variables.each { |key, value| instance_variable_set("@#{key}", value) }

# Gerando o conteúdo do arquivo a partir do template
generated_content = erb_template.result(binding)

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

# Escrevendo o conteúdo gerado no arquivo com nome aleatório
File.write(random_filename, generated_content)

puts "Arquivo de configuração gerado com sucesso!"
puts "Nome do arquivo: #{random_filename}"
puts "\nConteúdo do arquivo:"
puts "=" * 50
puts generated_content
puts "=" * 50