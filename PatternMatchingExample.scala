object PatternMatchingExample {
  def matchExample(x: Any): String = x match {
    case 0 => "Zero"
    case 1 => "One"
    case n: Int if n < 0 => s"Negative number: $n"
    case n: Int => s"Positive number: $n"
    case s: String => s"String: $s"
    case _: List[_] => "A list"
    case _ => "Unknown type"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(0))         // Zero
    println(matchExample(5))         // Positive number: 5
    println(matchExample(-3))        // Negative number: -3
    println(matchExample("hello"))   // String: hello
    println(matchExample(List(1,2,3))) // A list
    println(matchExample(3.14))      // Unknown type
  }
}