<#
.SYNOPSIS
    Adds JCC to an engine's Unreal Build Tool (Compiler=Jcc, and a UBT executor that hands
    each build to jcc-build, the build scheduler),
    then rebuilds UBT. Run once per engine, and again after an engine upgrade.

.DESCRIPTION
    Runs install_jcc.py (beside this script) with the engine's own Python, which:
      - copies JccPackage.cs and JccBuildExecutor.cs to Engine\Restricted\JCC\,
      - adds eighteen marked lines to nine UBT files and one to the editor's list of compilers
        (docs/ubt-compiler-jcc.md lists them),
      - with -Project, sets Compiler=Jcc in the project's Config\DefaultEngine.ini (check it in, and
        every machine, UGS and Horde build with Jcc),
    and then runs Engine\Build\BatchFiles\BuildUBT.bat. Distributed builds through Horde need
    nothing more: the executor signs in to Horde as UBT does (docs/distributed-builds.md).

    Works from this repository (tools\engine\) and from inside a package (JCC\Engine\),
    where it finds the engine in the folders above the package.

.PARAMETER Engine
    The folder that holds Engine\. Default: the first such folder above this script.

.PARAMETER Check
    Report whether every edit is in place (and with -Project, which compiler the project's builds
    use and which file sets it); change nothing.

.PARAMETER Uninstall
    Take every edit and file out again; with -Project, also put back the project's Compiler= line.

.PARAMETER Project
    The .uproject: make Jcc its compiler in Config\DefaultEngine.ini (the line it replaces is kept
    as a comment). With -Check, report the compiler its builds use.

.PARAMETER SkipUbtBuild
    Change the files only; do not rebuild UBT.
#>
param(
    [string]$Engine,
    [switch]$Check,
    [switch]$Uninstall,
    [string]$Project,
    [switch]$SkipUbtBuild
)

$ErrorActionPreference = "Stop"
$script = Join-Path $PSScriptRoot "install_jcc.py"
$arguments = @($script)
if ($Engine) { $arguments += @("--engine", $Engine) }
if ($Check) { $arguments += "--check" }
if ($Uninstall) { $arguments += "--uninstall" }
if ($Project) { $arguments += @("--project", $Project) }

# The engine's own Python, so nothing else has to be installed.
$python = $null
$dir = if ($Engine) { (Resolve-Path $Engine).Path } else { (Resolve-Path $PSScriptRoot).Path }
while ($dir) {
    # Engine\Binaries\ThirdParty\Python3\Win64 up to UE 5.8; from 5.9 under a version folder
    # (Python3\3.13\Win64), the newest taken if there are several.
    $pythonRoot = Join-Path $dir "Engine\Binaries\ThirdParty\Python3"
    $candidates = @(Join-Path $pythonRoot "Win64\python.exe")
    if (Test-Path $pythonRoot) {
        $candidates += Get-ChildItem $pythonRoot -Directory |
            Where-Object { $_.Name -match '^\d+(\.\d+)*$' } |
            Sort-Object { [version]($_.Name + $(if ($_.Name -notmatch '\.') { '.0' })) } -Descending |
            ForEach-Object { Join-Path $_.FullName "Win64\python.exe" }
    }
    $candidate = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($candidate) { $python = $candidate; if (-not $Engine) { $Engine = $dir }; break }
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
