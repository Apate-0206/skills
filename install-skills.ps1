[CmdletBinding()]
param(
    [string]$Destination = (Join-Path $HOME '.codex\skills')
)

$libraryRoot = Split-Path -Parent $PSCommandPath
New-Item -ItemType Directory -Force -Path $Destination | Out-Null

$skills = Get-ChildItem -LiteralPath $libraryRoot -Directory | Where-Object {
    Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md')
}

foreach ($skill in $skills) {
    $target = Join-Path $Destination $skill.Name
    Copy-Item -LiteralPath $skill.FullName -Destination $target -Recurse -Force
    Write-Host "Installed $($skill.Name) to $target"
}

Write-Host 'Start a new Codex turn to use newly installed or updated skills.'
