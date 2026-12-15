<#
.SYNOPSIS
    Adds UnrealCompiler to an engine's Unreal Build Tool (Compiler=Ucc, and a UBT executor that hands
    each build to ucc-build, the build scheduler),
    then rebuilds UBT. Run once per engine, and again after an engine upgrade.

.DESCRIPTION
    Runs install_ucc.py (beside this script) with the engine's own Python, which:
      - copies UccPackage.cs and UccBuildExecutor.cs to Engine\Restricted\UnrealCompiler\,
      - adds seventeen marked lines to eight UBT files (docs/ubt-compiler-ucc.md lists them),
      - makes Ucc the compiler in Engine\Saved\UnrealBuildTool\BuildConfiguration.xml, merged into
        what is there, so every build (UGS, the IDE, Build.bat) uses it with no -Compiler= argument,
    and then runs Engine\Build\BatchFiles\BuildUBT.bat. Distributed builds through Horde need
    nothing more: the executor signs in to Horde as UBT does (docs/distributed-builds.md).

    Works from this repository (tools\engine\) and from inside a package (UnrealCompiler\Engine\),
    where it finds the engine in the folders above the package.

.PARAMETER Engine
    The folder that holds Engine\. Default: the first such folder above this script.

.PARAMETER Check
    Report whether every edit is in place, and which compiler builds use; change nothing.

.PARAMETER Uninstall
    Take every edit and file out again, and put back the compiler setting Ucc replaced.

.PARAMETER NoCompilerSetting
    Leave BuildConfiguration.xml alone: builds use Ucc only with Compiler=Ucc set elsewhere or
    -Compiler=Ucc.

.PARAMETER Project
    With -Check: the .uproject, so that its own Saved\UnrealBuildTool\BuildConfiguration.xml counts.

.PARAMETER SkipUbtBuild
    Change the files only; do not rebuild UBT.
#>
param(
    [string]$Engine,
    [switch]$Check,
    [switch]$Uninstall,
    [switch]$NoCompilerSetting,
    [string]$Project,
    [switch]$SkipUbtBuild
)

$ErrorActionPreference = "Stop"
$script = Join-Path $PSScriptRoot "install_ucc.py"
$arguments = @($script)
if ($Engine) { $arguments += @("--engine", $Engine) }
if ($Check) { $arguments += "--check" }
if ($Uninstall) { $arguments += "--uninstall" }
if ($NoCompilerSetting) { $arguments += "--no-compiler-setting" }
if ($Project) { $arguments += @("--project", $Project) }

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
