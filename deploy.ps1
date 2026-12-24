# Poora script ek block hai: koi bhi error aaye to aage kuch nahi chalega
& {
  $ErrorActionPreference = 'Stop'
  if ($PSScriptRoot) { Set-Location $PSScriptRoot }
  if (!(Test-Path 'pubspec.yaml')) { throw 'Pehle anurag_dev folder me jao' }

  # purana build hata do, taaki fail hone par wahi deploy na ho
  if (Test-Path 'build\web') { Remove-Item 'build\web' -Recurse -Force }
  flutter build web --release
  if ($LASTEXITCODE -ne 0) { throw 'Build fail hua' }
  if (!(Test-Path 'build\web\main.dart.js')) { throw 'Build output nahi mila' }

  $tmp = Join-Path $env:TEMP ('site_' + (Get-Date -Format 'yyyyMMddHHmmss'))
  git clone https://github.com/Anurag9807/Anurag9807.github.io.git $tmp
  if ($LASTEXITCODE -ne 0) { throw 'Clone fail hua' }
  Get-ChildItem $tmp -Force | Where-Object Name -ne '.git' | Remove-Item -Recurse -Force
  Copy-Item 'build\web\*' $tmp -Recurse -Force
  New-Item (Join-Path $tmp '.nojekyll') -ItemType File -Force | Out-Null
  git -C $tmp add -A
  git -C $tmp commit -m 'Update portfolio'
  if ($LASTEXITCODE -ne 0) { throw 'Commit fail hua' }
  git -C $tmp push origin main
  if ($LASTEXITCODE -ne 0) { throw 'Push fail hua' }
  Write-Host 'Live: https://anurag9807.github.io (1-2 minute baad Ctrl+F5)'
}
