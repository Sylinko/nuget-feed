[CmdletBinding()]
param(
    [string]$Version,
    [DateTimeOffset]$RunCreatedAt,
    [int]$RunNumber
)

$ErrorActionPreference = 'Stop'
if ($Version) {
    if ($Version -cnotmatch '^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.999-sylinko\.[1-9][0-9]*$') {
        throw 'Explicit versions must use UPSTREAM_MAJOR.MINOR.PATCH.999-sylinko.REVISION.'
    }
    foreach ($component in ($Version.Split('-')[0].Split('.'))) {
        if ([long]$component -gt [int]::MaxValue) { throw 'NuGet numeric version components must fit Int32.' }
    }
    return $Version
}

if (-not $PSBoundParameters.ContainsKey('RunCreatedAt') -or $RunNumber -lt 1) {
    throw 'Date-based versions require the original workflow run creation time and a positive run number.'
}

# Original UTC creation time and run number do not change on a rerun.
"999.$($RunCreatedAt.UtcDateTime.ToString('yyyyMMdd')).$RunNumber-sylinko"
