# Template Nim para gerar código repetitivo
# Este template demonstra como usar macros para gerar código repetitivo

import macros

# Macro para gerar múltiplas funções com base em um padrão
macro generateFunctions(funcNames: varargs[untyped]): untyped =
  result = newStmtList()
  for funcName in funcNames:
    let funcDef = quote do:
      proc `funcName`() =
        echo "Executando função " & astToStr(`funcName`)
    result.add(funcDef)

# Exemplo de uso do template para gerar funções repetitivas
generateFunctions:
  minhaFuncao1
  minhaFuncao2
  minhaFuncao3
  processarDado
  calcularValor
  validarEntrada

# Template para gerar tipos e procedimentos associados
macro generateTypeAndProc(typeName: untyped, fieldName: untyped, fieldType: typedesc): untyped =
  result = newStmtList()
  
  # Definir o tipo
  let typeDef = quote do:
    type `typeName` = object
      `fieldName`: `fieldType`
  
  # Gerar um procedimento para inicializar
  let procDef = quote do:
    proc init`typeName`(`fieldName`: `fieldType`): `typeName` =
      result.`fieldName` = `fieldName`
  
  # Gerar um procedimento para imprimir
  let printProc = quote do:
    proc print(result: `typeName`) =
      echo "Tipo: ", astToStr(`typeName`), ", Campo: ", result.`fieldName`
  
  result.add(typeDef)
  result.add(procDef)
  result.add(printProc)

# Exemplo de uso para gerar tipos e procedimentos repetitivos
generateTypeAndProc(Pessoa, nome, string)
generateTypeAndProc(Numero, valor, int)

# Template para gerar loops com diferentes estruturas
macro generateLoops(count: static[int]): untyped =
  result = newStmtList()
  
  for i in 1..count:
    let loopProcName = ident("loopExemplo" & $i)
    let loopCode = quote do:
      proc `loopProcName`() =
        echo "Loop exemplo ", `i`
        for j in 1..`i`:
          echo "  Iteração ", j
    result.add(loopCode)

generateLoops(3)

# Procedimento principal para demonstrar o uso dos templates gerados
proc main() =
  echo "Executando funções geradas:"
  minhaFuncao1()
  minhaFuncao2()
  minhaFuncao3()
  
  echo "\nExecutando funções de processamento:"
  processarDado()
  calcularValor()
  validarEntrada()
  
  echo "\nTrabalhando com tipos gerados:"
  let pessoa1 = initPessoa("João")
  let numero1 = initNumero(42)
  pessoa1.print()
  numero1.print()
  
  echo "\nExecutando loops gerados:"
  loopExemplo1()
  loopExemplo2()
  loopExemplo3()

when isMainModule:
  main()