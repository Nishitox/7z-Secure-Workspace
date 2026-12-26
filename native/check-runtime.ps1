param([Parameter(Mandatory = $true)][string]$Bridge)

$ErrorActionPreference = "Stop"
# PE import names are null-terminated ASCII. Also run on packaging hosts
# where the Visual Studio tools (dumpbin) may be unavailable.
$Image = Get-Content -LiteralPath $Bridge -Raw -Encoding ASCII
if ($Image -notmatch 'KERNEL32\.dll\x00') {
    throw "Could not identify Windows imports in $Bridge."
}
if ($Image -match '(?:MSVCP|VCRUNTIME|CONCRT)\d+[a-z0-9_]*\.dll\x00') {
    $Dependency = $Matches[0].TrimEnd([char]0)
    throw "Found $Dependency in $Bridge. Rebuild with native\build-native.ps1 using the static MSVC runtime (/MT)."
}
