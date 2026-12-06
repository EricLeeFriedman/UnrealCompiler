<#
.SYNOPSIS
    Makes Unreal Build Tool run every build through ucc-build.

.DESCRIPTION
    UBT picks its executor from a fixed list, so this adds ours to the engine checkout:

    1. copies tools/engine/ubt/UccBuildExecutor.cs to
       Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, which UBT's project
       compiles along with its own sources;
    2. adds one line to the start of ExecutorFactory.GetExecutor and PrecreateExecutor that
       returns that executor when ucc-build is installed;
    3. copies the built ucc-build.exe and ucc-server.exe to Engine/Binaries/Win64/UnrealCompiler/;
    4. rebuilds UBT.

    Every UBT build, from Build.bat, an IDE or UAT, then hands its actions to ucc-build. Set
    UCC_BUILD_DISABLE=1 to use UBT's own executor for a build, and UCC_BUILD_ARGS for more ucc-build
    options (for example "--server <path>\ucc-server.exe"). Run it again after rebuilding ucc-build.
    -Uninstall takes all of it out again. See docs/ubt-executor.md.

.PARAMETER Engine
    The engine's root folder. Default: engine\ in this repository.

.PARAMETER Config
    Which build of ucc-build to copy: Release (default) or Debug.
#>
param(
    [string]$Engine,
    [string]$Config = "Release",
    [switch]$Uninstall,
    [switch]$SkipUbtBuild
)

$ErrorActionPreference = "Stop"
$repo = Resolve-Path (Join-Path $PSScriptRoot "..\..")
if (-not $Engine) { $Engine = Join-Path $repo "engine" }
$ubtSource = Join-Path $Engine "Engine\Source\Programs\UnrealBuildTool"
$factory = Join-Path $ubtSource "Executors\ExecutorFactory.cs"
$sourceDir = Join-Path $Engine "Engine\Restricted\UnrealCompiler\Source\Programs\UnrealBuildTool"
$binDir = Join-Path $Engine "Engine\Binaries\Win64\UnrealCompiler"
if (-not (Test-Path $factory)) { throw "No UnrealBuildTool source at $ubtSource; is -Engine the engine's root folder?" }

# The line added to each method, and how it is found again.
$marker = "// UnrealCompiler: ucc-build executor"
$hook = "`t`t{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(logger); if (uccBuild != null) { return uccBuild; } } $marker"
$methods = @("public ActionExecutor GetExecutor(", "public ActionExecutor? PrecreateExecutor(")

$text = [System.IO.File]::ReadAllText($factory)
$newline = if ($text.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = [System.Collections.Generic.List[string]]::new($text -split "`r?`n")
for ($i = $lines.Count - 1; $i -ge 0; --$i) {
    if ($lines[$i].Contains($marker)) { $lines.RemoveAt($i) }
}
if (-not $Uninstall) {
    foreach ($method in $methods) {
        $at = -1
        for ($i = 0; $i -lt $lines.Count; ++$i) { if ($lines[$i].Contains($method)) { $at = $i; break } }
        if ($at -lt 0) { throw "ExecutorFactory.cs has no '$method'; this UBT version needs a new hook" }
        while ($lines[$at].Trim() -ne "{") { ++$at }  # the method body's opening brace
        $lines.Insert($at + 1, $hook)
    }
}
$updated = [string]::Join($newline, $lines)
if ($updated -ne $text) {
    [System.IO.File]::WriteAllText($factory, $updated, (New-Object System.Text.UTF8Encoding($text.StartsWith([char]0xFEFF))))
}

if ($Uninstall) {
    foreach ($dir in @((Join-Path $Engine "Engine\Restricted\UnrealCompiler"), $binDir)) {
        if (Test-Path $dir) { Remove-Item -Recurse -Force $dir }
    }
    Write-Host "Removed the ucc-build executor from $Engine"
} else {
    New-Item -ItemType Directory -Force $sourceDir | Out-Null
    Copy-Item (Join-Path $PSScriptRoot "ubt\UccBuildExecutor.cs") $sourceDir -Force
    New-Item -ItemType Directory -Force $binDir | Out-Null
    $built = $true
    foreach ($exe in @("exec\$Config\ucc-build.exe", "server\$Config\ucc-server.exe")) {
        $path = Join-Path $repo "build\src\$exe"
        if (Test-Path $path) { Copy-Item $path $binDir -Force } else { $built = $false; Write-Warning "$path is not built yet" }
    }
    if (-not $built) {
        Write-Warning "UBT uses its own executor until ucc-build.exe is in ${binDir}: build this repository and run this script again"
    }
    Write-Host "Installed the ucc-build executor into $Engine"
}

if (-not $SkipUbtBuild) {
    Write-Host "Rebuilding UnrealBuildTool"
    & cmd /c (Join-Path $Engine "Engine\Build\BatchFiles\BuildUBT.bat")
    if ($LASTEXITCODE -ne 0) { throw "BuildUBT.bat failed with exit code $LASTEXITCODE" }
}
