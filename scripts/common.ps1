# Helpers shared by the step scripts. Dot-source it: . "$PSScriptRoot\common.ps1"

function Write-Status {
    # One aligned, coloured line per item: "  <state>  <message>"
    param(
        [Parameter(Mandatory)] [string] $State,
        [Parameter(Mandatory)] [string] $Message
    )
    $colors = @{ ok = 'DarkGray'; done = 'Green'; todo = 'Yellow'; warn = 'Yellow'; fail = 'Red' }
    $color = $colors[$State]
    if (-not $color) { $color = 'Gray' }
    Write-Host ('  {0,-9}{1}' -f $State, $Message) -ForegroundColor $color
}

function Resolve-RepoPath {
    # Absolute path of a file in this repo, given its path relative to the repo root.
    param([Parameter(Mandatory)] [string] $RelativePath)
    [System.IO.Path]::GetFullPath((Join-Path (Split-Path $PSScriptRoot) $RelativePath))
}
