<#
.SYNOPSIS
    Builds the folder UBT uses as its Clang toolchain, with our driver shim in place of clang-cl.exe.

.DESCRIPTION
    UBT's ClangCustom compiler takes its toolchain from the LLVM_CUSTOM_PATH environment variable
    and expects the layout of an LLVM install. This script creates that layout:

        <Dest>\bin\clang-cl.exe    our driver shim (ucc-shim.exe), which forwards to the compile server
        <Dest>\bin\ucc-server.exe  the compile server; the shim starts it on demand
        <Dest>\bin\ucc.cfg         where the real clang-cl and the server are, and the shim's settings
        <Dest>\bin\lld-link.exe    copy of the real linker (UBT links with lld-link from this folder)
        <Dest>\lib                 junction to the real LLVM lib folder (compiler headers, runtime libs)

    Nothing in the engine or in the LLVM install is changed. Run it again after rebuilding.

.PARAMETER BuildDir
    Where CMake built ucc-shim.exe and ucc-server.exe. Default: <repo>\build

.PARAMETER Config
    Which configuration to take when the build folder holds several (Visual Studio generators).
    Default: Release

.PARAMETER LlvmDir
    The real LLVM install. Default: %ProgramFiles%\LLVM

.PARAMETER Dest
    The toolchain folder to create. Default: <repo>\ucc-toolchain

.PARAMETER NoPchDebugInfo
    Leave pch_debug_info out of ucc.cfg, so every compile runs exactly as UBT wrote it. By default
    the shim adds /clang:-fpch-debuginfo to compiles that create a precompiled header (see
    docs/compile-server.md). Rebuild the PCHs after changing this.

.PARAMETER Frontend
    Our frontend compiles: ucc.cfg gets frontend = 1, so each compile of a .cpp file to an object
    is made by our frontend and LLVM (the real clang.exe beside clang-cl.exe, at -O2), and falls
    back to clang-cl where ours cannot make a complete object; PCH creation and C files stay with
    clang-cl. Each compile adds a line to <Dest>\frontend.log saying who compiled it, and why
    clang-cl did when it did. See docs/build-scheduler.md, "Our frontend in a stock UBT build".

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

# Runs a server command for its exit code alone. Windows PowerShell 5 turns anything a program
# writes to stderr into an error when $ErrorActionPreference is 'Stop', even when redirected.
function Invoke-Server([string]$Flag) {
    $ErrorActionPreference = 'Continue'
    & $Server $Flag 2>$null | Out-Null
}

function Find-Built([string]$Name) {
    # Ninja puts it in <build>\src\server, Visual Studio generators add a configuration folder.
    $hits = @(Get-ChildItem -LiteralPath $BuildDir -Recurse -Filter $Name -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending)
    if ($hits.Count -eq 0) {
        throw "$Name not found under $BuildDir. Build first (cmake --build build --config $Config), or pass -BuildDir."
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
$Server = Join-Path $Bin 'ucc-server.exe'
$Config = Join-Path $Bin 'ucc.cfg'
$Lib = Join-Path $Dest 'lib'

if ($Check) {
    $ok = $true
    foreach ($item in @($Shim, $Server, $Config, (Join-Path $Bin 'lld-link.exe'), $Lib)) {
        $there = Test-Path -LiteralPath $item
        if (-not $there) { $ok = $false }
        Write-Host ("  [{0}] {1}" -f $(if ($there) { 'ok' } else { '!!' }), $item)
    }
    if ($ok) {
        Write-Host "  shim reports clang-cl $(Get-FileVersion $Shim); real clang-cl is $(Get-FileVersion $RealClang)"
        Invoke-Server '--ping'
        Write-Host ("  server: {0}" -f $(if ($LASTEXITCODE -eq 0) { 'running' } else { 'not running (the shim starts it on demand)' }))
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
$BuiltServer = Find-Built 'ucc-server.exe'

# UBT reads the file version of clang-cl.exe to decide which Clang it found, so the shim must
# carry the version of the compiler it forwards to.
$realVersion = Get-FileVersion $RealClang
$shimVersion = Get-FileVersion $BuiltShim
if ($realVersion -ne $shimVersion) {
    throw "The shim was built as clang-cl $shimVersion but $RealClang is $realVersion. Reconfigure with: cmake -DUCC_CLANG_VERSION=$realVersion <build dir>, then rebuild."
}

# A server from an earlier install keeps its executable locked; ask it to exit.
if (Test-Path -LiteralPath $Server) {
    Invoke-Server '--stop'
    for ($i = 0; $i -lt 50; $i++) {
        Invoke-Server '--ping'
        if ($LASTEXITCODE -ne 0) { break }
        Start-Sleep -Milliseconds 100
    }
}

New-Item -ItemType Directory -Force -Path $Bin | Out-Null
Copy-Item -LiteralPath $BuiltShim -Destination $Shim -Force
Copy-Item -LiteralPath $BuiltServer -Destination $Server -Force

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
    "real_compiler = $RealClang",
    "server = $Server"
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
