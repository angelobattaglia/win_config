<#
.SYNOPSIS
    Creates the top-level folder layout.
.DESCRIPTION
    C:\Data      personal data
    C:\Git       git repositories
    C:\Software  programs installed outside Program Files
    Folders that already exist are left alone.
.EXAMPLE
    .\scripts\folders.ps1 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string[]] $Path = @('C:\Data', 'C:\Git', 'C:\Software')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'common.ps1')

foreach ($dir in $Path) {
    if (Test-Path -LiteralPath $dir -PathType Container) {
        Write-Status ok $dir
    }
    elseif ($PSCmdlet.ShouldProcess($dir, 'Create folder')) {
        $null = New-Item -ItemType Directory -Path $dir
        Write-Status done $dir
    }
}
