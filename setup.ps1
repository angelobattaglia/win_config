<#
.SYNOPSIS
    Sets up a Windows machine: folders, apps, tweaks, Terminal settings.
.DESCRIPTION
    Runs these steps in order (all of them by default):

      folders   create C:\Data, C:\Git, C:\Software        scripts\folders.ps1
      packages  install the apps in config\packages.psd1   scripts\packages.ps1
      tweaks    apply the values in config\tweaks.psd1     scripts\tweaks.ps1
      terminal  copy config\terminal\settings.json         scripts\terminal.ps1

    Every step skips what is already done, so re-running is safe. A failing
    step does not stop the ones after it. Use -WhatIf to preview.
.PARAMETER Step
    Run only these steps.
.PARAMETER Group
    Package groups to install (packages step). Default: all groups.
.EXAMPLE
    .\setup.ps1 -WhatIf
.EXAMPLE
    .\setup.ps1 -Step packages -Group core,dev
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [ValidateSet('folders', 'packages', 'tweaks', 'terminal')]
    [string[]] $Step = @('folders', 'packages', 'tweaks', 'terminal'),

    [string[]] $Group
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$order = @('folders', 'packages', 'tweaks', 'terminal')
$failed = @()

foreach ($name in ($order | Where-Object { $Step -contains $_ })) {
    Write-Host "`n==> $name" -ForegroundColor Cyan
    $stepArgs = @{ WhatIf = $WhatIfPreference }
    if ($name -eq 'packages' -and $Group) { $stepArgs.Group = $Group }
    try {
        & (Join-Path $PSScriptRoot "scripts\$name.ps1") @stepArgs
    }
    catch {
        Write-Host "  $name failed: $($_.Exception.Message)" -ForegroundColor Red
        $failed += $name
    }
}

if ($failed) {
    Write-Host "`nFinished with errors in: $($failed -join ', '). Fix them and re-run those steps." -ForegroundColor Red
    exit 1
}
Write-Host "`nDone." -ForegroundColor Green
exit 0  # don't leak the exit code of the last winget call
