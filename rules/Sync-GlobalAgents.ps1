[CmdletBinding()]
param(
    [string]$Source
)

$ErrorActionPreference = 'Stop'

if (-not $PSBoundParameters.ContainsKey('Source')) {
    $Source = Join-Path $PSScriptRoot 'AGENTS.md'
}

if (-not (Test-Path -LiteralPath $Source -PathType Leaf)) {
    throw "Source file not found: $Source"
}

$sourcePath = (Get-Item -LiteralPath $Source).FullName

foreach ($directory in '.claude', '.gemini', '.codex') {
    $targetDirectory = Join-Path $HOME $directory
    $targetPath = Join-Path $targetDirectory 'AGENTS.md'

    [System.IO.Directory]::CreateDirectory($targetDirectory) | Out-Null
    [System.IO.File]::Copy($sourcePath, $targetPath, $true)
    Write-Output "Synced $targetPath"
}
