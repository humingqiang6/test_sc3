proc printMultiplicationTable() =
  echo "Multiplication Table (1-10):"
  echo ""
  for i in 1..10:
    for j in 1..10:
      let result = i * j
      stdout.write align($result, 4)
    echo ""

# Call the procedure to display the table
printMultiplicationTable()