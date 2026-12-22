# Install LTX-Quasar agent ke folder agent OpenCode (Windows).
# Hanya menyalin agents\ltx-quasar.md; tidak menyentuh opencode.json / API key.
$ErrorActionPreference = "Stop"

$src = Join-Path $PSScriptRoot "agents\ltx-quasar.md"
if (-not (Test-Path $src)) { throw "File tidak ditemukan: $src" }

$destDir = Join-Path $env:USERPROFILE ".config\opencode\agents"
$dest = Join-Path $destDir "ltx-quasar.md"
New-Item -ItemType Directory -Force -Path $destDir | Out-Null

if ((Test-Path $dest) -and ((Get-FileHash $src).Hash -ne (Get-FileHash $dest).Hash)) {
    $bak = "$dest.bak-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Copy-Item $dest $bak
    Write-Host "File lama disimpan sebagai: $bak"
}

Copy-Item $src $dest -Force
Write-Host "Terpasang: $dest"
Write-Host ""
Write-Host "Pakai sekali jalan : opencode run --agent ltx-quasar `"tugas kamu...`""
Write-Host "Jadikan default    : tambahkan `"default_agent`": `"ltx-quasar`" ke"
Write-Host "                     $env:USERPROFILE\.config\opencode\opencode.json"
Write-Host "                     (gabungkan, jangan timpa config), lalu restart OpenCode."
