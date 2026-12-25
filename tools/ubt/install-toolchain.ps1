<#
.SYNOPSIS
    Builds the folder UBT uses as its Clang toolchain, with our driver shim in place of clang-cl.exe.

.DESCRIPTION
    UBT's ClangCustom compiler takes its toolchain from the LLVM_CUSTOM_PATH environment variable
    and expects the layout of an LLVM install. This script creates that layout:

        <Dest>\bin\clang-cl.exe    our driver shim (ucc-shim.exe)
        <Dest>\bin\ucc.cfg         where the real clang-cl is, and the shim's settings
        <Dest>\bin\lld-link.exe    copy of the real linker (UBT links with lld-link from this folder)
        <Dest>\lib                 junction to the real LLVM lib folder (compiler headers, runtime libs)

    Nothing in the engine or in the LLVM install is changed. Run it again after rebuilding.

.PARAMETER BuildDir
    Where build.py built ucc-shim.exe (searched for the newest). Default: <repo>\build

.PARAMETER Config
    The folder name to prefer when the build folder holds several builds. Default: Release

.PARAMETER LlvmDir
    The real LLVM install. Default: %ProgramFiles%\LLVM

.PARAMETER Dest
    The toolchain folder to create. Default: <repo>\ucc-toolchain

.PARAMETER NoPchDebugInfo
    Leave pch_debug_info out of ucc.cfg, so every compile runs exactly as UBT wrote it. By default
    the shim adds /clang:-fpch-debuginfo to compiles that create a precompiled header (see
    docs/driver.md). Rebuild the PCHs after changing this.

.PARAMETER Frontend
    Our frontend compiles: ucc.cfg gets frontend = 1, so each compile of a C++ or C file to an
    object is made by our frontend and LLVM (the real clang.exe beside clang-cl.exe, at -O2), and
    falls back to clang-cl where ours cannot make a complete object. Each compile adds a line to
    <Dest>\frontend.log saying who compiled it, and why clang-cl did when it did. See
    docs/build-scheduler.md, "Our frontend in a stock UBT build".

.PARAMETER Check
    Report the state of an existing toolchain folder and change nothing.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File tools\ubt\install-toolchain.ps1
#>
[CmdletBinding()]
param(
    [string]$BuildDir = "",
    [string]$Config = "Release",
    [string]$LlvmDir = "",
    [string]$Dest = "",
    [switch]$NoPchDebugInfo,
    [switch]$Frontend,
    [switch]$Check
)

$ErrorActionPreference = 'Stop'
$Repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
if (-not $BuildDir) { $BuildDir = Join-Path $Repo 'build' }
if (-not $LlvmDir) { $LlvmDir = Join-Path $env:ProgramFiles 'LLVM' }
if (-not $Dest) { $Dest = Join-Path $Repo 'ucc-toolchain' }
$Bin = Join-Path $Dest 'bin'

function Get-FileVersion([string]$Path) {
    $v = (Get-Item -LiteralPath $Path).VersionInfo
    "$($v.FileMajorPart).$($v.FileMinorPart).$($v.FileBuildPart)"
}

function Find-Built([string]$Name) {
    # build.py puts it in <build>\<config>\bin.
    $hits = @(Get-ChildItem -LiteralPath $BuildDir -Recurse -Filter $Name -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending)
    if ($hits.Count -eq 0) {
        throw "$Name not found under $BuildDir. Build first (python build.py --config release), or pass -BuildDir."
    }
    $preferred = @($hits | Where-Object { $_.Directory.Name -eq $Config })
    if ($preferred.Count -gt 0) { return $preferred[0].FullName }
    $hits[0].FullName
}

$RealClang = Join-Path $LlvmDir 'bin\clang-cl.exe'
$RealLinker = Join-Path $LlvmDir 'bin\lld-link.exe'
$RealBackend = Join-Path $LlvmDir 'bin\clang.exe'
$FrontendLog = Join-Path $Dest 'frontend.log'
$RealLib = Join-Path $LlvmDir 'lib'
$Shim = Join-Path $Bin 'clang-cl.exe'
$Config = Join-Path $Bin 'ucc.cfg'
$Lib = Join-Path $Dest 'lib'

if ($Check) {
    $ok = $true
    foreach ($item in @($Shim, $Config, (Join-Path $Bin 'lld-link.exe'), $Lib)) {
        $there = Test-Path -LiteralPath $item
        if (-not $there) { $ok = $false }
        Write-Host ("  [{0}] {1}" -f $(if ($there) { 'ok' } else { '!!' }), $item)
    }
    if ($ok) {
        Write-Host "  shim reports clang-cl $(Get-FileVersion $Shim); real clang-cl is $(Get-FileVersion $RealClang)"
        if (Test-Path -LiteralPath $FrontendLog) {
            $counts = Get-Content -LiteralPath $FrontendLog | ForEach-Object { ($_ -split "`t")[0] } | Group-Object | ForEach-Object { "$($_.Name) $($_.Count)" }
            Write-Host "  frontend.log: $($counts -join ', ')"
        }
    }
    exit $(if ($ok) { 0 } else { 1 })
}

$needs = @($RealClang, $RealLinker, $RealLib)
if ($Frontend) { $needs += $RealBackend }
foreach ($needed in $needs) {
    if (-not (Test-Path -LiteralPath $needed)) { throw "$needed not found. Install LLVM, or pass -LlvmDir." }
}
$BuiltShim = Find-Built 'ucc-shim.exe'

# UBT reads the file version of clang-cl.exe to decide which Clang it found, so the shim must
# carry the version of the compiler it forwards to.
$realVersion = Get-FileVersion $RealClang
$shimVersion = Get-FileVersion $BuiltShim
if ($realVersion -ne $shimVersion) {
    throw "The shim was built as clang-cl $shimVersion but $RealClang is $realVersion. Rebuild with: python build.py --clang-version $realVersion"
}

# Installs made before the compile server was removed have one, which may still be running and then
# keeps its file locked: ask it to exit, and delete it. (Windows PowerShell 5 turns what a program
# writes to stderr into an error when $ErrorActionPreference is 'Stop', even when redirected.)
$OldServer = Join-Path $Bin 'ucc-server.exe'
if (Test-Path -LiteralPath $OldServer) {
    $ErrorActionPreference = 'Continue'
    & $OldServer '--stop' 2>$null | Out-Null
    for ($i = 0; $i -lt 50 -and (Test-Path -LiteralPath $OldServer); $i++) {
        Remove-Item -LiteralPath $OldServer -Force -ErrorAction SilentlyContinue
        if (Test-Path -LiteralPath $OldServer) { Start-Sleep -Milliseconds 100 }
    }
    $ErrorActionPreference = 'Stop'
    if (Test-Path -LiteralPath $OldServer) { Write-Warning "$OldServer is no longer used and could not be deleted" }
}

New-Item -ItemType Directory -Force -Path $Bin | Out-Null
Copy-Item -LiteralPath $BuiltShim -Destination $Shim -Force

$linkerCopy = Join-Path $Bin 'lld-link.exe'
$real = Get-Item -LiteralPath $RealLinker
$have = Get-Item -LiteralPath $linkerCopy -ErrorAction SilentlyContinue
if (-not $have -or $have.Length -ne $real.Length -or $have.LastWriteTimeUtc -ne $real.LastWriteTimeUtc) {
    Copy-Item -LiteralPath $RealLinker -Destination $linkerCopy -Force
}

# A junction needs no admin rights and works across drives. It is only ever removed with rmdir,
# which deletes the link itself and never what it points to.
if (Test-Path -LiteralPath $Lib) {
    $item = Get-Item -LiteralPath $Lib -Force
    if ($item.LinkType -ne 'Junction') { throw "$Lib exists and is not a junction; move it away and rerun." }
    if (@($item.Target)[0].TrimEnd('\') -ne $RealLib.TrimEnd('\')) {
        cmd /c rmdir "$Lib"
        if ($LASTEXITCODE -ne 0) { throw "could not remove the old junction at $Lib" }
    }
}
if (-not (Test-Path -LiteralPath $Lib)) {
    New-Item -ItemType Junction -Path $Lib -Target $RealLib | Out-Null
}

$lines = @(
    '# Written by tools\ubt\install-toolchain.ps1. Read by the driver shim next to this file.',
    "real_compiler = $RealClang"
)
if (-not $NoPchDebugInfo) { $lines += 'pch_debug_info = 1' }
if ($Frontend) { $lines += @('frontend = 1', "clang = $RealBackend", "frontend_log = $FrontendLog") }
[System.IO.File]::WriteAllLines($Config, $lines, (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Toolchain folder ready: $Dest"
Write-Host "  clang-cl.exe   driver shim, reports clang-cl $shimVersion"
Write-Host "  real compiler  $RealClang"
if ($Frontend) { Write-Host "  frontend       ours, LLVM step $RealBackend, log $FrontendLog" }
Write-Host ""
Write-Host "Build with it (the benchmark does this for the 'ucc' toolchain):"
Write-Host "  set LLVM_CUSTOM_PATH=$Dest"
Write-Host "  UnrealBuildTool.exe <Target> Win64 Development -Compiler=ClangCustom -CompilerVersion=$shimVersion -NoUBA"
