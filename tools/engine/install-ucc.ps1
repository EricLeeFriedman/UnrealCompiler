<#
.SYNOPSIS
    Adds UnrealCompiler to an engine's Unreal Build Tool (Compiler=Ucc, and a UBT executor that hands
    each build to ucc-build, the build scheduler),
    then rebuilds UBT. Run once per engine, and again after an engine upgrade.

.DESCRIPTION
    Runs install_ucc.py (beside this script) with the engine's own Python, which:
      - copies UccPackage.cs and UccBuildExecutor.cs to Engine\Restricted\UnrealCompiler\,
      - adds seventeen marked lines to eight UBT files (docs/ubt-compiler-ucc.md lists them),
    and then runs Engine\Build\BatchFiles\BuildUBT.bat.

    Works from this repository (tools\engine\) and from inside a package (UnrealCompiler\Engine\),
    where it finds the engine in the folders above the package.

.PARAMETER Engine
    The folder that holds Engine\. Default: the first such folder above this script.

.PARAMETER Check
    Report whether every edit is in place, change nothing.

.PARAMETER Uninstall
    Take every edit and file out again.
#>
param(
    [string]$Engine,
    [switch]$Check,
    [switch]$Uninstall,
    [switch]$SkipUbtBuild
)

$ErrorActionPreference = "Stop"
$script = Join-Path $PSScriptRoot "install_ucc.py"
$arguments = @($script)
if ($Engine) { $arguments += @("--engine", $Engine) }
if ($Check) { $arguments += "--check" }
if ($Uninstall) { $arguments += "--uninstall" }

# The engine's own Python, so nothing else has to be installed.
$python = $null
$dir = if ($Engine) { (Resolve-Path $Engine).Path } else { (Resolve-Path $PSScriptRoot).Path }
while ($dir) {
    $candidate = Join-Path $dir "Engine\Binaries\ThirdParty\Python3\Win64\python.exe"
    if (Test-Path $candidate) { $python = $candidate; if (-not $Engine) { $Engine = $dir }; break }
    $dir = Split-Path $dir -Parent
}
if (-not $python) { $python = "python" }

& $python @arguments
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if (-not $Check -and -not $SkipUbtBuild) {
    if (-not $Engine) { throw "Pass -Engine so UBT can be rebuilt" }
    Write-Host "Rebuilding UnrealBuildTool"
    & cmd /c (Join-Path $Engine "Engine\Build\BatchFiles\BuildUBT.bat")
    if ($LASTEXITCODE -ne 0) { throw "BuildUBT.bat failed with exit code $LASTEXITCODE" }
}
