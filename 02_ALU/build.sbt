scalaVersion := "2.12.13"

scalacOptions ++= Seq(
  "-deprecation",
  "-feature",
  "-unchecked",
  "-Xfatal-warnings",
  "-language:reflectiveCalls",
)

resolvers ++= Seq(
  Resolver.sonatypeRepo("snapshots"),
  Resolver.sonatypeRepo("releases")
)

// Chisel 3.5
addCompilerPlugin("edu.berkeley.cs" % "chisel3-plugin" % "3.5.0" cross CrossVersion.full)
libraryDependencies += "edu.berkeley.cs" %% "chisel3" % "3.5.0"
libraryDependencies += "edu.berkeley.cs" %% "chiseltest" % "0.5.0"

// Compile ALU and Divider source files
Compile / unmanagedSources := Seq(
  baseDirectory.value / "src" / "main" / "scala" / "ALU.scala",
  baseDirectory.value / "src" / "main" / "scala" / "MakeVerilog.scala",
  baseDirectory.value / "src" / "main" / "scala" / "UIntDivider.scala",
  baseDirectory.value / "src" / "main" / "scala" / "SIntDivider.scala"
)

// Compile ALU and Signed Divider testbenches
Test / unmanagedSources := Seq(
  baseDirectory.value / "src" / "test" / "scala" / "alu_tb.scala",
  baseDirectory.value / "src" / "test" / "scala" / "sint_divider_tb.scala"
)
