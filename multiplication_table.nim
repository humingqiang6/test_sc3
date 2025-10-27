proc printMultiplicationTable(n: int) =
  for i in 1..n:
    for j in 1..n:
      stdout.write((i * j).align(4))
    stdout.write("\n")

printMultiplicationTable(10)