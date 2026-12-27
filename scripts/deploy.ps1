[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$AddOns,
    [string]$Addon,
    [string]$Expected,
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'
$tool = Join-Path $PSScriptRoot 'inventory.py'
$arguments = @('-3', '-B', $tool, $AddOns)
if ($Addon) { $arguments += @('--addon', $Addon) }
if ($Expected) { $arguments += @('--expected', $Expected) }
if ($Apply) {
    if (-not $Addon) { throw 'Specify a single addon.' }
    if (Get-Process -Name 'Wow*' -ErrorAction SilentlyContinue) { throw 'Close WoW before deployment.' }
    $arguments += '--apply'
}
& py @arguments
if ($LASTEXITCODE -ne 0) { throw 'Inventory or deployment failed.' }
