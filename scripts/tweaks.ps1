<#
.SYNOPSIS
    Applies the per-user registry tweaks in config\tweaks.psd1.
.DESCRIPTION
    Each tweak sets one registry value. Values that already match are left
    alone, and a value of the wrong type is replaced. No admin rights needed.
.PARAMETER List
    Show the state of every tweak, and change nothing.
.EXAMPLE
    .\scripts\tweaks.ps1 -List
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch] $List
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'common.ps1')

$tweaks = @((Import-PowerShellDataFile -LiteralPath (Resolve-RepoPath 'config\tweaks.psd1')).Tweaks)
$changed = 0

foreach ($t in $tweaks) {
    $key = Get-Item -LiteralPath $t.Path -ErrorAction SilentlyContinue
    $current = $null
    $currentType = $null
    if ($key -and $key.GetValueNames() -contains $t.Name) {
        $current = $key.GetValue($t.Name)
        $currentType = $key.GetValueKind($t.Name).ToString()
    }

    if ($currentType -eq $t.Type -and "$current" -eq "$($t.Value)") {
        Write-Status ok $t.Description
        continue
    }

    $shown = if ($null -eq $currentType) { '(not set)' } else { "$current ($currentType)" }
    $change = "$shown -> $($t.Value) ($($t.Type))"
    if ($List) { Write-Status todo "$($t.Description): $change"; continue }

    if ($PSCmdlet.ShouldProcess("$($t.Path)\$($t.Name)", "Set $change")) {
        if (-not $key) { $null = New-Item -Path $t.Path -Force }
        $null = New-ItemProperty -LiteralPath $t.Path -Name $t.Name -Value $t.Value -PropertyType $t.Type -Force
        Write-Status done $t.Description
        $changed++
    }
}

if ($changed) {
    Write-Status warn 'Sign out and back in for every change to take effect.'
}
