# Programa Haskell: Gravador de Arquivo com Nome Aleatório

Este projeto contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Descrição

O programa `random_file_writer.hs` faz o seguinte:

1. Lê a entrada do usuário (texto digitado até que o usuário finalize com Ctrl+D em Unix ou Ctrl+Z em Windows)
2. Gera um nome de arquivo aleatório baseado no timestamp atual e um número aleatório
3. Salva o conteúdo digitado em um arquivo com esse nome aleatório
4. Informa ao usuário o nome do arquivo salvo

## Formato do nome do arquivo

O nome do arquivo gerado segue o padrão: `output_YYYYMMDD_HHMMSS_RRRR.txt`

Onde:
- `YYYYMMDD` é a data (ano, mês, dia)
- `HHMMSS` é a hora (hora, minuto, segundo)
- `RRRR` é um número aleatório entre 1000 e 9999

## Como compilar e executar

Para compilar o programa:

```bash
ghc random_file_writer.hs
```

Para executar:

```bash
./random_file_writer
```

Ou execute diretamente sem compilar:

```bash
runhaskell random_file_writer.hs
```

## Dependências

- GHC (Glasgow Haskell Compiler) ou
- Haskell Platform

## Exemplo de uso

```
Digite o texto que deseja salvar no arquivo (pressione Enter para finalizar):
Olá, este é um teste!
Esta é a segunda linha.
^D (para finalizar a entrada no Unix)
Conteúdo salvo no arquivo: output_20231101_103045_1234.txt
```