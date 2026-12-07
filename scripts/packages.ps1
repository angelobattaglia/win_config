<#
.SYNOPSIS
    Installs the apps listed in config\packages.psd1 with winget.
.DESCRIPTION
    Apps that are already installed are skipped, so the script is safe to
    re-run. A failed install does not stop the others; failures are listed at
    the end and the script then throws.
.PARAMETER Group
    Only install apps in these groups (see config\packages.psd1). Default: all.
.PARAMETER List
    Show which of the selected apps are installed, and install nothing.
.EXAMPLE
    .\scripts\packages.ps1 -List
.EXAMPLE
    .\scripts\packages.ps1 -Group core,dev
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string[]] $Group,
    [switch] $List
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'common.ps1')

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'winget not found. Update "App Installer" from the Microsoft Store, then open a new terminal.'
}

$packages = @((Import-PowerShellDataFile -LiteralPath (Resolve-RepoPath 'config\packages.psd1')).Packages)
$known = @($packages | ForEach-Object { $_.Group } | Sort-Object -Unique)
if ($Group) {
    $unknown = @($Group | Where-Object { $known -notcontains $_ })
    if ($unknown) { throw "Unknown group(s): $($unknown -join ', '). Known groups: $($known -join ', ')." }
    $packages = @($packages | Where-Object { $Group -contains $_.Group })
}

# Exit codes winget uses for "nothing to do".
$nothingToDo = @(
    0x8A150061  # APPINSTALLER_CLI_ERROR_PACKAGE_ALREADY_INSTALLED
    0x8A15002B  # APPINSTALLER_CLI_ERROR_UPDATE_NOT_APPLICABLE
)
$common = @('--exact', '--source', 'winget', '--accept-source-agreements', '--disable-interactivity')
$failed = @()

foreach ($pkg in $packages) {
    $id = $pkg.Id
    $label = '{0,-38} [{1}]' -f $id, $pkg.Group

    $null = winget list --id $id @common
    if ($LASTEXITCODE -eq 0) { Write-Status ok $label; continue }
    if ($List) { Write-Status todo $label; continue }
    if (-not $PSCmdlet.ShouldProcess($id, 'winget install')) { continue }

    $installArgs = @('install', '--id', $id) + $common + '--accept-package-agreements'
    if ($pkg.ContainsKey('Location')) { $installArgs += '--location', $pkg.Location }
    if ($pkg.ContainsKey('Override')) { $installArgs += '--override', $pkg.Override }

    Write-Status install $label
    & winget @installArgs
    if ($LASTEXITCODE -eq 0 -or $nothingToDo -contains $LASTEXITCODE) {
        Write-Status done $label
    }
    else {
        Write-Status fail ('{0} (winget exit code 0x{1:X8})' -f $label, $LASTEXITCODE)
        $failed += $id
    }
}

if ($failed) {
    throw "winget could not install: $($failed -join ', '). Re-run to retry."
}
