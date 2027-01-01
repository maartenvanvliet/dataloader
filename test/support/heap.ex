defmodule Dataloader.TestHeap do
  # The largest heap, in words, among this process and the tasks above it, up to
  # but not including `test_pid`.
  def largest(test_pid) do
    [self() | Process.get(:"$ancestors", [])]
    |> Enum.take_while(&(&1 != test_pid))
    |> Enum.map(fn pid ->
      {:total_heap_size, words} = Process.info(pid, :total_heap_size)
      words
    end)
    |> Enum.max()
  end
end
