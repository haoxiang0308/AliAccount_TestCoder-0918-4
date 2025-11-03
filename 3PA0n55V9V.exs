# Exemplo de concorrência em Elixir usando processos

# 1. Criando processos com spawn
IO.puts "=== Exemplo 1: Criando processos com spawn ==="

# Função simples para executar em um processo
hello = fn name ->
  receive do
    {:greeting, msg} ->
      IO.puts "#{msg} #{name}!"
  end
end

# Criando um novo processo
pid = spawn(fn -> hello.("Elixir") end)

# Enviando uma mensagem para o processo
send(pid, {:greeting, "Olá"})

# 2. Usando processos para cálculos concorrentes
IO.puts "\n=== Exemplo 2: Cálculos concorrentes ==="

# Função para calcular o quadrado de um número
square_calc = fn number ->
  Process.sleep(1000) # Simula um trabalho
  number * number
end

# Criando uma lista de números para calcular
numbers = [1, 2, 3, 4, 5]

# Criando processos para calcular os quadrados concorrentemente
parent = self()
processes = Enum.map(numbers, fn num ->
  spawn(fn ->
    result = square_calc.(num)
    send(parent, {:result, num, result})
  end)
end)

# Coletando os resultados
Enum.each(1..length(numbers), fn _ ->
  receive do
    {:result, original, squared} ->
      IO.puts "O quadrado de #{original} é #{squared}"
  after
    5000 -> IO.puts "Tempo esgotado esperando por resultado"
  end
end)

# 3. Usando Agent para estado compartilhado
IO.puts "\n=== Exemplo 3: Usando Agent para estado compartilhado ==="

# Criando um agente contador
{:ok, counter} = Agent.start_link(fn -> 0 end)

# Função para incrementar o contador em paralelo
increment = fn ->
  1..100 |> Enum.each(fn _ ->
    Agent.update(counter, &(&1 + 1))
  end)
end

# Criando múltiplos processos para incrementar concorrentemente
Enum.each(1..5, fn _ ->
  spawn(increment)
end)

# Esperando um pouco para os processos terminarem
Process.sleep(2000)

# Obtendo o valor final do contador
final_count = Agent.get(counter, &(&1))
IO.puts "Contador final após incrementos concorrentes: #{final_count}"

# 4. Demonstração de concorrência com GenServer (usando uma implementação simples)
IO.puts "\n=== Exemplo 4: Demonstração de concorrência com GenServer-like ==="

# Criando um processo servidor simples
server_pid = spawn(fn ->
  loop = fn loop ->
    receive do
      {:request, client_pid, :get_count} ->
        send(client_pid, {:response, 42})
        loop.(loop)
      {:request, client_pid, {:increment, value}} ->
        send(client_pid, {:response, value + 1})
        loop.(loop)
    end
  end
  loop.(loop)
end)

# Enviando requisições concorrentes ao servidor
requests = [:get_count, {:increment, 5}, {:increment, 10}]

Enum.each(requests, fn req ->
  spawn(fn ->
    send(server_pid, {:request, self(), req})
    receive do
      {:response, result} ->
        IO.puts "Resposta para #{inspect(req)}: #{result}"
    after
      1000 -> IO.puts "Timeout para requisição #{inspect(req)}"
    end
  end)
end)

# Esperando um pouco para os resultados
Process.sleep(1000)

IO.puts "\n=== Fim dos exemplos de concorrência ==="