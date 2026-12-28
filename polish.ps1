& {
  $ErrorActionPreference = 'Stop'
  Set-Location $PSScriptRoot

  # 1. Share preview ke liye chhoti photo
  Add-Type -AssemblyName System.Drawing
  $img = [System.Drawing.Image]::FromFile("$PWD\assets\images\my1.png")
  $bmp = New-Object System.Drawing.Bitmap 600, 600
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.InterpolationMode = 'HighQualityBicubic'
  $g.DrawImage($img, 0, 0, 600, 600)
  $bmp.Save("$PWD\web\preview.jpg", [System.Drawing.Imaging.ImageFormat]::Jpeg)
  $g.Dispose(); $bmp.Dispose(); $img.Dispose()

  # 2. index.html me meta tags aur loading screen
  $p = "$PWD\web\index.html"
  $s = [IO.File]::ReadAllText($p)
  if (!$s.Contains('id="splash"')) {
    if ($s -notmatch '</head>' -or $s -notmatch '<body[^>]*>') { throw 'index.html ka format alag hai' }
    Copy-Item $p "$PWD\index.html.bak"
    $meta = @'
  <meta name="description" content="Flutter and mobile app developer. Apps on Google Play and App Store.">
  <meta property="og:type" content="website">
  <meta property="og:title" content="Anurag Pratap Singh | Mobile App Developer">
  <meta property="og:description" content="Flutter, React Native and Kotlin developer. See my apps and projects.">
  <meta property="og:url" content="https://anurag9807.github.io/">
  <meta property="og:image" content="https://anurag9807.github.io/preview.jpg">
  <meta name="twitter:card" content="summary">
</head>
'@
    $splash = @'
$0
  <div id="splash" style="position:fixed;inset:0;z-index:9999;display:flex;flex-direction:column;align-items:center;justify-content:center;background:#F6F7FB;font-family:system-ui,sans-serif;transition:opacity .4s">
    <div style="width:72px;height:72px;border-radius:50%;border:4px solid #dcd9ff;border-top-color:#6C63FF;animation:spin 1s linear infinite"></div>
    <div style="margin-top:20px;font-size:20px;font-weight:700;color:#0D1321">Anurag Pratap Singh</div>
    <div style="margin-top:4px;font-size:13px;color:#5B6478">Loading portfolio...</div>
    <style>@keyframes spin{to{transform:rotate(360deg)}}</style>
  </div>
  <script>
    window.addEventListener('flutter-first-frame', function () {
      var e = document.getElementById('splash');
      e.style.opacity = 0;
      setTimeout(function () { e.remove(); }, 400);
    });
  </script>
'@
    $s = [regex]::Replace($s, '(?i)\s*<meta name="description"[^>]*>', '')
    $s = [regex]::Replace($s, '<title>[^<]*</title>', '<title>Anurag Pratap Singh | Portfolio</title>')
    $s = $s.Replace('</head>', $meta)
    $s = [regex]::Replace($s, '<body[^>]*>', $splash)
    [IO.File]::WriteAllText($p, $s, (New-Object Text.UTF8Encoding $false))
  }

  # 3. Live karo aur code save karo
  $ErrorActionPreference = 'Continue'
  powershell -ExecutionPolicy Bypass -File .\deploy.ps1
  if ($LASTEXITCODE -ne 0) { throw 'Deploy fail hua' }
  git add -A
  git commit -m 'Add loading screen and share preview'
  git push https://github.com/Anurag9807/Anurag9807.github.io.git source
}
