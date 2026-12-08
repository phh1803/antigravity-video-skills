$ErrorActionPreference = 'Stop'
$TargetDir = Join-Path $env:USERPROFILE '.gemini\config\skills'
New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null

$SourceSkills = Join-Path $PSScriptRoot 'skills'
Get-ChildItem -Directory $SourceSkills | ForEach-Object {
  $dest = Join-Path $TargetDir $_.Name
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse -Force $_.FullName $dest
  Write-Host "Installed skill: $($_.Name) -> $dest"
}

Write-Host ""
Write-Host "Done! All 5 Antigravity Video Studio skills are installed for Windows."
