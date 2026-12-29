& {
  $ErrorActionPreference = 'Stop'
  Set-Location $PSScriptRoot
  $enc = New-Object Text.UTF8Encoding $false
  $p = "$PWD\lib\main.dart"
  $script:s = [IO.File]::ReadAllText($p)
  if ($script:s.Contains("import 'story.dart';")) { throw 'Pehle hi lag chuka hai' }
  if (!(Test-Path 'lib\story.dart')) { throw 'story.dart ko lib folder me rakho' }
  function Swap($pattern, $new) {
    if (![regex]::IsMatch($script:s, $pattern)) { throw "Not found: $pattern" }
    $script:s = [regex]::Replace($script:s, $pattern, $new)
  }
  Swap "import 'extras.dart';" "import 'extras.dart';`nimport 'story.dart';"
  Swap "(?s)HeroSection\(.*?(?=_sec\('apps')" "Story(go: go, keys: keys),`n                        "
  Swap "_sec\('exp', 'Experience'\),\s*_exp\(\)," ''
  Swap "_sec\('about', 'About & skills'\),\s*for \(final a in about\) _bullet\(a\)," "_sec(null, 'Skills'),"
  Swap "ContactSection\(key: keys\['contact'\]\)," "AboutMe(key: keys['about']), // ignore: prefer_const_constructors`n                        ContactSection(key: keys['contact']),"
  Swap 'Built with Flutter' 'Thanks for visiting'

  New-Item 'assets\images\showcase' -ItemType Directory -Force | Out-Null
  New-Item 'assets\images\showcase\.gitkeep' -ItemType File -Force | Out-Null
  $y = [IO.File]::ReadAllText("$PWD\pubspec.yaml")
  $y = [regex]::Replace($y, '(?m)^[ \t]*- assets/images/Burgundy_iPhone\.png[ \t]*\r?\n', '')
  if (!$y.Contains('assets/images/showcase/')) {
    $y = [regex]::Replace($y, '(?m)^([ \t]*)- assets/images/(my1\.png)?[ \t]*(?=\r?$)', "`$0`n`$1- assets/images/showcase/")
  }
  if (!$y.Contains('assets/images/showcase/')) { throw 'pubspec.yaml me assets line nahi mili' }

  Copy-Item $p "$p.bak6"
  [IO.File]::WriteAllText($p, $script:s, $enc)
  [IO.File]::WriteAllText("$PWD\pubspec.yaml", $y, $enc)
  Write-Host 'Done. Ab chalao: flutter run -d chrome'
}
