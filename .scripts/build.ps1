#requires -Version 7.0
param([ValidateSet('Debug','Release')][string]$Configuration = 'Release')
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\scriptHelper.ps1"
Set-Location -LiteralPath $repoRoot
& dotnet build $solution -c $Configuration
if ($LASTEXITCODE) { throw "dotnet build failed (exit $LASTEXITCODE)" }
