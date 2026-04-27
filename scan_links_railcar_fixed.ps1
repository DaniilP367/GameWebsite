$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$files = Get-ChildItem -Path $root -File -Recurse -Include *.html,*.css,*.js | Where-Object { $_.FullName -notmatch '\\assets\\ext\\' }
$external = New-Object System.Collections.Generic.List[string]
$missing = New-Object System.Collections.Generic.List[string]

foreach ($f in $files) {
  $raw = Get-Content -LiteralPath $f.FullName -Raw -ErrorAction SilentlyContinue
  if ($null -eq $raw) { continue }

  foreach ($m in [regex]::Matches($raw, 'https?://[^\s"''\)\>]+')) {
    $url = $m.Value
    if ($url -notmatch 'w3\.org/2000/svg') {
      $external.Add("$($f.FullName) -> $url")
    }
  }

  foreach ($m in [regex]::Matches($raw, '(?:src|href)=["'']([^"'']+)["'']')) {
    $ref = $m.Groups[1].Value
    if ($ref -match '^(#|mailto:|tel:|javascript:|data:|https?://)') { continue }
    if ($ref -match '\.(css|js|png|jpg|jpeg|gif|svg|webp|avif|ico)(\?|$)') {
      $clean = ($ref -replace '\?.*$','') -replace '/', '\'
      $path = Join-Path $root $clean
      if (-not (Test-Path -LiteralPath $path)) {
        $missing.Add("$($f.FullName) -> $ref")
      }
    }
  }
}

Write-Host "=== EXTERNAL URLS ==="
if ($external.Count -eq 0) { Write-Host "None" } else { $external | Sort-Object -Unique }

Write-Host ""
Write-Host "=== MISSING LOCAL REFERENCES ==="
if ($missing.Count -eq 0) { Write-Host "None" } else { $missing | Sort-Object -Unique }

Write-Host ""
Write-Host "Scanned $($files.Count) file(s). External URLs: $($external.Count). Missing: $($missing.Count)."
