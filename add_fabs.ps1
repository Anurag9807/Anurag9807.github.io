& {
  $ErrorActionPreference = 'Stop'
  Set-Location $PSScriptRoot
  $enc = New-Object Text.UTF8Encoding $false
  if (!(Test-Path 'lib\fabs.dart')) { throw 'fabs.dart ko lib folder me rakho' }

  $p = "$PWD\lib\main.dart"
  $s = [IO.File]::ReadAllText($p)
  if (!$s.Contains("import 'fabs.dart';")) {
    foreach ($need in "import 'extras.dart';", 'return Scaffold(') {
      if (!$s.Contains($need)) { throw "Not found: $need" }
    }
    Copy-Item $p "$p.bak5"
    $s = $s.Replace("import 'extras.dart';", "import 'extras.dart';`nimport 'fabs.dart';")
    $s = $s.Replace('return Scaffold(', 'return Scaffold(floatingActionButton: Fabs(sc: sc),')
    [IO.File]::WriteAllText($p, $s, $enc)
  }
  if (Test-Path 'web\resume.pdf') {
    $f = "$PWD\lib\fabs.dart"
    $c = [IO.File]::ReadAllText($f).Replace('const hasResume = false;', 'const hasResume = true;')
    [IO.File]::WriteAllText($f, $c, $enc)
    Write-Host 'Resume button ON'
  } else {
    Write-Host 'web\resume.pdf nahi mili, Resume button abhi band hai'
  }
  Write-Host 'Done. Ab chalao: flutter run -d chrome'
}
