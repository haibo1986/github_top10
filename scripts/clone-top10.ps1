param(
    [string]$DataFile = "data/top-repos-2026-06.json",
    [string]$OutputDir = "repos",
    [string]$Proxy = "http://127.0.0.1:7897"
)

$ErrorActionPreference = "Stop"

if ($Proxy) {
    $env:HTTP_PROXY = $Proxy
    $env:HTTPS_PROXY = $Proxy
}

$repos = Get-Content -Raw $DataFile | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

foreach ($repo in $repos) {
    $targetName = $repo.fullName -replace "/", "__"
    $targetPath = Join-Path $OutputDir $targetName

    if (Test-Path $targetPath) {
        Write-Host "Skip existing $($repo.fullName) -> $targetPath"
        continue
    }

    Write-Host "Clone $($repo.fullName) -> $targetPath"
    git clone --depth 1 $repo.url $targetPath
}

