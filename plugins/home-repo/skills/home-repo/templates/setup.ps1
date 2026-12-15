# Clones every repository listed in repos.txt that is not in the workspace yet.
# Safe to run again: existing clones are left alone.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

foreach ($raw in Get-Content (Join-Path $root 'repos.txt')) {
    $line = $raw.Trim()
    if ($line -eq '' -or $line.StartsWith('#')) { continue }

    $folder, $alias, $remote, $base = $line.Split('|') | ForEach-Object { $_.Trim() }
    $repo = Join-Path $root $folder
    if (Test-Path (Join-Path $repo '.git')) { continue }

    Write-Host "Cloning $folder"
    git clone $remote $repo
    if ($LASTEXITCODE -ne 0) { throw "git clone failed for $folder" }
}
