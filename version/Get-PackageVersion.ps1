[CmdletBinding()]
param(
    [Parameter(Mandatory)][DateTimeOffset]$RunCreatedAt,
    [Parameter(Mandatory)][ValidateRange(1, 2147483647)][int]$RunNumber
)

# Original UTC creation time and run number do not change on a rerun.
"999.$($RunCreatedAt.UtcDateTime.ToString('yyyyMMdd')).$RunNumber-sylinko"
