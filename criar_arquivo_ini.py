import iniparse
import random
import string

# Cria um objeto de configuração INI
config = iniparse.ConfigParser()

# Adiciona seções e chaves de exemplo
config.add_section('app')
config.set('app', 'nome', 'MeuAplicativo')
config.set('app', 'versao', '1.0.0')
config.set('app', 'debug', 'true')

config.add_section('banco')
config.set('banco', 'host', 'localhost')
config.set('banco', 'porta', '5432')
config.set('banco', 'nome', 'meubanco')

# Gera um nome de arquivo aleatório
nome_arquivo = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.ini'

# Escreve o arquivo INI
with open(nome_arquivo, 'w') as arquivo_ini:
    config.write(arquivo_ini)

print(f'Arquivo INI criado com sucesso: {nome_arquivo}')