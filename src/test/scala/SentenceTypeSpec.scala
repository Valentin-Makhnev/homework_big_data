import org.scalatest.funsuite.AnyFunSuite

class SentenceTypeSpec extends AnyFunSuite {
  test("classifies mixed question, statement, exclamation, and neutral text") {
    val text =
      "hi there, how are you today? I'd like to present to you the washing machine 9001. " +
        "You have been nominated to win one of these! Just make sure you don't break it"

    assertResult("Q|S|E|N") {
      SentenceType.sentenceTypes(text)
    }
  }

  test("classifies single sentence endings") {
    assertResult("Q")(SentenceType.sentenceTypes("Really?"))
    assertResult("E")(SentenceType.sentenceTypes("Great!"))
    assertResult("S")(SentenceType.sentenceTypes("Done."))
  }

  test("classifies neutral text without sentence punctuation") {
    assertResult("N")(SentenceType.sentenceTypes(""))
    assertResult("N")(SentenceType.sentenceTypes("No punctuation"))
  }

  test("does not add neutral after trailing whitespace") {
    assertResult("Q")(SentenceType.sentenceTypes("Really?   "))
  }

  test("keeps sentence types in source order") {
    assertResult("Q|S|E|N") {
      SentenceType.sentenceTypes("One? Two. Three! Four")
    }
  }
}
