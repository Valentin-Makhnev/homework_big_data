object SentenceType {
  def sentenceTypes(text: String): String = {
    def typeOf(ch: Char): Option[Char] = ch match {
      case '?' => Some('Q')
      case '!' => Some('E')
      case '.' => Some('S')
      case _   => None
    }

    val input = text.trim
    val types = input.iterator.flatMap(typeOf).toVector

    val codesWithNeutralEnding =
      if (input.isEmpty || typeOf(input.last).isEmpty) types :+ 'N'
      else types

    codesWithNeutralEnding.mkString("|")
  }
}

object SentenceTypeDemo extends App {
  val text =
    "hi there, how are you today? I'd like to present to you the washing machine 9001. " +
      "You have been nominated to win one of these! Just make sure you don't break it"

  println(SentenceType.sentenceTypes(text))
}
