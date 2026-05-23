$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$scalaLib = Join-Path $projectRoot "tools\scala-2.13.16\lib"
$outputDir = Join-Path $projectRoot "out"
$sourceFile = Join-Path $projectRoot "src\main\scala\SentenceType.scala"

$compilerClasspath = @(
  (Join-Path $scalaLib "scala-compiler-2.13.16.jar"),
  (Join-Path $scalaLib "scala-library-2.13.16.jar"),
  (Join-Path $scalaLib "scala-reflect-2.13.16.jar")
) -join ";"

$runtimeClasspath = @(
  $outputDir,
  (Join-Path $scalaLib "scala-library-2.13.16.jar")
) -join ";"

if (Test-Path $outputDir) {
  Remove-Item -LiteralPath $outputDir -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

java '-Dscala.usejavacp=true' `
  -cp $compilerClasspath `
  scala.tools.nsc.Main `
  -classpath (Join-Path $scalaLib "scala-library-2.13.16.jar") `
  -d $outputDir `
  $sourceFile

java -cp $runtimeClasspath SentenceTypeDemo
