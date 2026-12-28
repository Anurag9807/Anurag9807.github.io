& {
  $ErrorActionPreference = 'Stop'
  Set-Location $PSScriptRoot
  $p = "$PWD\lib\main.dart"
  $s = [IO.File]::ReadAllText($p)
  if ($s.Contains("import 'insights.dart';")) { throw 'Charts pehle hi add hain' }
  if (!(Test-Path 'lib\insights.dart')) { throw 'insights.dart ko lib folder me rakho' }
  foreach ($need in "import 'extras.dart';", "_sec('exp', 'Experience'),") {
    if (!$s.Contains($need)) { throw "Not found: $need" }
  }
  flutter pub add fl_chart
  if ($LASTEXITCODE -ne 0) { throw 'fl_chart add nahi hua' }
  Copy-Item $p "$p.bak4"
  $s = $s.Replace("import 'extras.dart';", "import 'extras.dart';`nimport 'insights.dart';")
  $s = $s.Replace("_sec('exp', 'Experience'),", "InsightsSection(), // ignore: prefer_const_constructors`n                        _sec('exp', 'Experience'),")
  [IO.File]::WriteAllText($p, $s, (New-Object Text.UTF8Encoding $false))
  Write-Host 'Done. Ab chalao: flutter run -d chrome'
}
