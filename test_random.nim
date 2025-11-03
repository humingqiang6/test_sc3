import std/random

randomize()

proc testRandom() =
  let num = rand(1000000)
  echo "Random number: ", num

testRandom()