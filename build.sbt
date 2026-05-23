ThisBuild / scalaVersion := "2.13.16"

lazy val root = (project in file("."))
  .settings(
    name := "rosettacode-sentence-type-scala",
    libraryDependencies += "org.scalatest" %% "scalatest" % "3.2.20" % Test
  )
