object RandomPatternMatch {
  // A function that demonstrates pattern matching on different types
  def processInput(input: Any): String = input match {
    case i: Int if i % 2 == 0 => s"$i is an even number"
    case i: Int => s"$i is an odd number"
    case s: String if s.length > 5 => s"'$s' is a long string"
    case s: String => s"'$s' is a short string"
    case b: Boolean => if (b) "Boolean true" else "Boolean false"
    case arr: Array[_] => s"Array with ${arr.length} elements"
    case list: List[_] => s"List with ${list.length} elements"
    case null => "Null value"
    case _ => s"Other type: ${input.getClass.getSimpleName}"
  }

  def main(args: Array[String]): Unit = {
    println(processInput(4))           // 4 is an even number
    println(processInput(7))           // 7 is an odd number
    println(processInput("Hello"))     // 'Hello' is a short string
    println(processInput("Hello World")) // 'Hello World' is a long string
    println(processInput(true))        // Boolean true
    println(processInput(Array(1,2,3))) // Array with 3 elements
    println(processInput(List(1,2)))   // List with 2 elements
  }
}