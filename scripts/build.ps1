#requires -Version 7.0
param([ValidateSet('Debug','Release')][string]$Configuration = 'Release', [Alias('h')][switch]$Help)
if ($Help) { Write-Host 'build.ps1 [Debug|Release]: builds the app. Release is the default.'; return }
. "$PSScriptRoot/helpers/scriptHelper.ps1"
trap { closeOut $_; break }
runNativeCommand dotnet @('build', $solution, '-c', $Configuration) 'Build'
closeOut
