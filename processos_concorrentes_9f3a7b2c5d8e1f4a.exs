# Processos em Elixir para Concorrência
# Demonstração de diferentes padrões de concorrência em Elixir

IO.puts("=== Demonstração de Concorrência em Elixir ===\n")

# Exemplo 1: Spawn básico de um novo processo
IO.puts("1. Spawn Básico:")
spawn(fn ->
  IO.puts("  Processo filho iniciado com PID: #{inspect(self())}")
  :timer.sleep(1000)
  IO.puts("  Processo filho terminado")
end)
IO.puts("  Processo pai continua executando...")
:timer.sleep(2000)

# Exemplo 2: Comunicação entre processos (Send/Receive) - função auxiliar definida antes
defmodule ProcessoReceptor do
  def loop do
    receive do
      {:msg, texto} ->
        IO.puts("  Receptor recebeu: #{texto}")
        loop()
      {:shutdown} ->
        IO.puts("  Receptor encerrado")
    after
      5000 ->
        IO.puts("  Receptor timeout")
    end
  end
end

IO.puts("\n2. Comunicação entre Processos (Send/Receive):")

receptor = spawn(ProcessoReceptor, :loop, [])

send(receptor, {:msg, "Olá do processo emissor!"})
:timer.sleep(100)
send(receptor, {:msg, "Mais uma mensagem!"})
:timer.sleep(100)
send(receptor, {:shutdown})
:timer.sleep(200)

# Exemplo 3: Task - Concorrência assíncrona
IO.puts("\n3. Tasks Concorrentes:")

t1 = Task.async(fn ->
  :timer.sleep(1000)
  "Resultado da task 1"
end)

t2 = Task.async(fn ->
  :timer.sleep(1000)
  "Resultado da task 2"
end)

t3 = Task.async(fn ->
  :timer.sleep(1000)
  "Resultado da task 3"
end)

IO.puts("  Aguardando resultados...")
IO.puts("  #{Task.await(t1)}")
IO.puts("  #{Task.await(t2)}")
IO.puts("  #{Task.await(t3)}")

# Exemplo 4: Agent - Estado compartilhado
IO.puts("\n4. Agent - Estado Compartilhado:")

{:ok, pid_agent} = Agent.start_link(fn -> 0 end)

IO.puts("  Estado inicial: #{Agent.get(pid_agent, & &1)}")

Agent.update(pid_agent, &(&1 + 10))
IO.puts("  Após adicionar 10: #{Agent.get(pid_agent, & &1)}")

Agent.update(pid_agent, &(&1 * 2))
IO.puts("  Após multiplicar por 2: #{Agent.get(pid_agent, & &1)}")

Agent.stop(pid_agent)

# Exemplo 5: Task.Supervisor
IO.puts("\n5. Task.Supervisor - Pool de Processos:")

{:ok, supervisor} = Task.Supervisor.start_link()

# Função auxiliar dentro de um módulo para Task.Supervisor
defmodule Calculos do
  def calculo_pesado(id) do
    :timer.sleep(500)
    "Cálculo #{id} concluído"
  end
end

tarefas = [
  Task.Supervisor.async(supervisor, fn -> Calculos.calculo_pesado(1) end),
  Task.Supervisor.async(supervisor, fn -> Calculos.calculo_pesado(2) end),
  Task.Supervisor.async(supervisor, fn -> Calculos.calculo_pesado(3) end)
]

resultados = Enum.map(tarefas, &Task.await(&1, :infinity))
Enum.each(resultados, fn resultado -> IO.puts("  #{resultado}") end)

Supervisor.stop(supervisor, :normal)

# Exemplo 6: Monitoramento de Processos
IO.puts("\n6. Monitoramento de Processos:")

monitor = spawn_monitor(fn ->
  :timer.sleep(1000)
  IO.puts("  Processo monitorado terminou")
end)

IO.puts("  PID do processo: #{inspect(elem(monitor, 0))}")
IO.puts("  Ref do monitor: #{inspect(elem(monitor, 1))}")

receive do
  {:DOWN, ref, :process, _pid, reason} ->
    IO.puts("  Processo DOWN: #{inspect(ref)}, Reason: #{inspect(reason)}")
after
  2000 ->
    IO.puts("  Timeout no monitoramento")
end

# Exemplo 7: Pipeline de Processos (Produtor/Consumidor)
IO.puts("\n7. Pipeline de Processos (Produtor/Consumidor):")

{:ok, canal} = Agent.start_link(fn -> [] end)

_produtor = spawn(fn ->
  Enum.each(1..5, fn n ->
    Agent.update(canal, fn lista -> lista ++ [n] end)
    :timer.sleep(100)
  end)
  IO.puts("  Produtor finalizado")
end)

consumidor = spawn(fn ->
  receive do
    :get_lista ->
      lista = Agent.get(canal, fn lista -> lista end)
      IO.puts("  Consumidor recebeu: #{inspect(lista)}")
  end
end)

:timer.sleep(600)
send(consumidor, :get_lista)
Agent.stop(canal)

IO.puts("\n=== Todos os exemplos concluídos! ===")
