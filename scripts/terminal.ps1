<#
.SYNOPSIS
    Syncs Windows Terminal's settings.json with config\terminal\settings.json.
.DESCRIPTION
    By default copies the repo's settings into Windows Terminal, after saving
    the live file next to itself as settings.json.<timestamp>.bak.
    With -Pull, copies the live settings into the repo instead, so changes
    made in Terminal's Settings UI can be reviewed and committed.
    Files that differ only in line endings count as identical.
.PARAMETER Pull
    Copy live settings -> repo instead of repo -> live.
.EXAMPLE
    .\scripts\terminal.ps1
.EXAMPLE
    .\scripts\terminal.ps1 -Pull
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch] $Pull
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'common.ps1')

$repoFile = Resolve-RepoPath 'config\terminal\settings.json'

# Where Terminal keeps settings: Store/winget install, Preview, unpackaged (zip, scoop).
$dirs = @(
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState"
    "$env:LOCALAPPDATA\Microsoft\Windows Terminal"
)
$liveFile = $dirs | ForEach-Object { Join-Path $_ 'settings.json' } |
    Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1

if (-not $liveFile) {
    # Installed but never started: LocalState may not exist yet, and Terminal
    # reads a settings.json placed there on first launch.
    if (-not $Pull -and (Test-Path -LiteralPath (Split-Path $dirs[0]))) {
        $liveFile = Join-Path $dirs[0] 'settings.json'
    }
    else {
        Write-Status warn 'Windows Terminal settings not found. Start Terminal once, then re-run this step.'
        return
    }
}

if ($Pull) { $source = $liveFile; $target = $repoFile }
else { $source = $repoFile; $target = $liveFile }

function Get-NormalizedText([string] $Path) {
    [System.IO.File]::ReadAllText($Path) -replace "`r`n", "`n"
}

if ((Test-Path -LiteralPath $target) -and (Get-NormalizedText $source) -ceq (Get-NormalizedText $target)) {
    Write-Status ok "$target is up to date"
    return
}

if ($PSCmdlet.ShouldProcess($target, "Copy $source")) {
    if (-not $Pull -and (Test-Path -LiteralPath $target)) {
        $backup = '{0}.{1:yyyyMMdd-HHmmss}.bak' -f $target, (Get-Date)
        Copy-Item -LiteralPath $target -Destination $backup
        Write-Status backup $backup
    }
    $null = New-Item -ItemType Directory -Path (Split-Path $target) -Force
    Copy-Item -LiteralPath $source -Destination $target -Force
    Write-Status done $target
}
