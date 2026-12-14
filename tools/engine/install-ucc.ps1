<#
.SYNOPSIS
    Adds UnrealCompiler to an engine's Unreal Build Tool (Compiler=Ucc, and a UBT executor that hands
    each build to ucc-build, the build scheduler),
    then rebuilds UBT. Run once per engine, and again after an engine upgrade.

.DESCRIPTION
    Runs install_ucc.py (beside this script) with the engine's own Python, which:
      - copies UccPackage.cs and UccBuildExecutor.cs to Engine\Restricted\UnrealCompiler\,
      - adds seventeen marked lines to eight UBT files (docs/ubt-compiler-ucc.md lists them),
    and then runs Engine\Build\BatchFiles\BuildUBT.bat. It also builds UbaCoordinatorHorde.dll
    (Epic's Horde coordinator for C++ hosts) when the engine lacks it, so ucc-build can get Horde
    agents for a distributed build (docs/distributed-builds.md).

    Works from this repository (tools\engine\) and from inside a package (UnrealCompiler\Engine\),
    where it finds the engine in the folders above the package.

.PARAMETER Engine
    The folder that holds Engine\. Default: the first such folder above this script.

.PARAMETER Check
    Report whether every edit is in place, change nothing.

.PARAMETER Uninstall
    Take every edit and file out again.

.PARAMETER SkipUbtBuild
    Change the files only; build neither UBT nor the Horde coordinator.

.PARAMETER SkipHordeCoordinator
    Do not build UbaCoordinatorHorde.dll. Builds UBT would distribute through Horde then run with
    UBT's own executor instead of ucc-build.
#>
param(
    [string]$Engine,
    [switch]$Check,
    [switch]$Uninstall,
    [switch]$SkipUbtBuild,
    [switch]$SkipHordeCoordinator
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

# ucc-build gets Horde agents through Epic's coordinator DLL, which the engine does not ship built.
# Without it a distributed build still works, through UBT's own executor, so a failure here only
# warns.
$coordinator = $null
if ($Engine) {
    $uba = Join-Path $Engine "Engine\Binaries\Win64\UnrealBuildAccelerator\x64"
    $coordinator = Join-Path $uba "UbaCoordinatorHorde.dll"
}
if ($coordinator -and -not $Uninstall) {
    if (Test-Path $coordinator) {
        Write-Host "Horde coordinator: $coordinator"
    } elseif ($Check) {
        Write-Host "Horde coordinator: not built ($coordinator); install-ucc.ps1 builds it"
    } elseif (-not $SkipUbtBuild -and -not $SkipHordeCoordinator -and (Test-Path (Join-Path $uba "UbaHost.dll"))) {
        Write-Host "Building UbaCoordinatorHorde (for distributed builds through Horde)"
        & cmd /c (Join-Path $Engine "Engine\Build\BatchFiles\Build.bat") UbaCoordinatorHorde Win64 Development
        if ($LASTEXITCODE -ne 0 -or -not (Test-Path $coordinator)) {
            Write-Warning "UbaCoordinatorHorde did not build (exit code $LASTEXITCODE). Builds distributed through Horde will use UBT's own executor; everything else is installed."
        }
    }
}
