$ErrorActionPreference = 'Stop'
$script = Join-Path $PSScriptRoot 'Get-PackageVersion.ps1'

# Keep release identity stable across jobs, time zones, and workflow reruns.
$first = & $script -RunCreatedAt '2026-12-07T00:30:00+08:00' -RunNumber 42
$rerun = & $script -RunCreatedAt '2026-12-06T16:30:00Z' -RunNumber 42
if ($first -ne '999.20261206.42-sylinko' -or $rerun -ne $first) { throw 'UTC/rerun identity changed.' }
if ((& $script -Version '12.2.1.999-sylinko.1') -ne '12.2.1.999-sylinko.1') { throw 'Explicit identity changed.' }
foreach ($version in @('12.2.1.1', '12.2.1.999+sylinko.1', '12.2.1.999-sylinko.0')) {
    $wasRejected = $false
    try { & $script -Version $version | Out-Null } catch { $wasRejected = $true }
    if (-not $wasRejected) { throw "Accepted a non-isolated version: $version" }
}
Write-Host 'Package version identity checks passed.'
