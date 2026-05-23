$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$scalaLib = Join-Path $projectRoot "tools\scala-2.13.16\lib"
$scalaTestLib = Join-Path $projectRoot "tools\scalatest-3.2.20\lib"
$mainOutputDir = Join-Path $projectRoot "out"
$testOutputDir = Join-Path $projectRoot "test-out"
$sourceFile = Join-Path $projectRoot "src\main\scala\SentenceType.scala"
$testFile = Join-Path $projectRoot "src\test\scala\SentenceTypeSpec.scala"
$scalaLibrary = Join-Path $scalaLib "scala-library-2.13.16.jar"
$scalaTestApp = Join-Path $scalaTestLib "scalatest-app_2.13-3.2.20.jar"
$scalaXml = Join-Path $scalaTestLib "scala-xml_2.13-2.1.0.jar"

$compilerClasspath = @(
  (Join-Path $scalaLib "scala-compiler-2.13.16.jar"),
  $scalaLibrary,
  (Join-Path $scalaLib "scala-reflect-2.13.16.jar")
) -join ";"

foreach ($dir in @($mainOutputDir, $testOutputDir)) {
  if (Test-Path $dir) {
    Remove-Item -LiteralPath $dir -Recurse -Force
  }
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

java '-Dscala.usejavacp=true' `
  -cp $compilerClasspath `
  scala.tools.nsc.Main `
  -classpath $scalaLibrary `
  -d $mainOutputDir `
  $sourceFile

$testCompileClasspath = @(
  $mainOutputDir,
  $scalaLibrary,
  $scalaTestApp,
  $scalaXml
) -join ";"

java '-Dscala.usejavacp=true' `
  -cp $compilerClasspath `
  scala.tools.nsc.Main `
  -classpath $testCompileClasspath `
  -d $testOutputDir `
  $testFile

$testRuntimeClasspath = @(
  $mainOutputDir,
  $testOutputDir,
  $scalaLibrary,
  $scalaTestApp,
  $scalaXml
) -join ";"

java -cp $testRuntimeClasspath org.scalatest.tools.Runner -o -s SentenceTypeSpec
