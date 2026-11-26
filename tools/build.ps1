param([switch]$Release)

$root = Split-Path $PSScriptRoot -Parent
dotnet build (Join-Path $root "src") -c $(if ($Release) { "Release" } else { "Debug" })
