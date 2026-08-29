param(
    [ValidateSet('Project','Global')]
    [string]$Mode = 'Project'
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $PSScriptRoot
$Source = Join-Path $RepoRoot '.agents\skills'

if (-not (Test-Path $Source)) {
    throw "Skills directory not found: $Source"
}

if ($Mode -eq 'Project') {
    Write-Host "Project skills are already installed at: $Source"
    Write-Host "Open this repository in Codex and use the skills from .agents/skills."
    exit 0
}

$Target = Join-Path $HOME '.agents\skills'
New-Item -ItemType Directory -Force -Path $Target | Out-Null

Get-ChildItem -Path $Source -Directory | ForEach-Object {
    $Dest = Join-Path $Target $_.Name
    if (Test-Path $Dest) {
        Remove-Item -Recurse -Force $Dest
    }
    Copy-Item -Recurse -Force $_.FullName $Dest
    Write-Host "Installed $($_.Name) -> $Dest"
}

Write-Host "Codex skills installed globally under $Target"
