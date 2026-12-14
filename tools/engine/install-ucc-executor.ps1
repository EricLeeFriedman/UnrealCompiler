<#
.SYNOPSIS
    Adds the UnrealCompiler executor to an engine's Unreal Build Tool. Run once per engine.

.DESCRIPTION
    UBT picks its executor from a fixed list and plugins cannot add one, so this is the engine
    change, kept as small as it can be:

    1. copies UccBuildExecutor.cs to
       Engine/Restricted/UnrealCompiler/Source/Programs/UnrealBuildTool/, a folder UBT's project
       compiles along with its own sources;
    2. adds one line to the start of ExecutorFactory.GetExecutor and PrecreateExecutor that
       returns that executor when it finds an UnrealCompiler package;
    3. rebuilds UBT.

    The compiler is not copied into the engine. The executor looks for the package folder
    (UnrealCompiler, made by tools/package/make-package.ps1) in a ThirdParty folder of the
    project or the engine at every build, and when there is none UBT builds as if nothing were
    installed. See docs/packaging.md. -Uninstall takes the change out again.

    This script works from this repository (tools/engine/) and from inside a package
    (UnrealCompiler/Engine/), where UccBuildExecutor.cs sits beside it.

.PARAMETER Engine
    The engine's root folder, the one that holds Engine\. Default: from a package, the first
    folder above it that holds an engine; from this repository, engine\.
#>
param(
    [string]$Engine,
    [switch]$Uninstall,
    [switch]$SkipUbtBuild
)

$ErrorActionPreference = "Stop"

function Test-EngineRoot([string]$Dir) {
    Test-Path (Join-Path $Dir "Engine\Source\Programs\UnrealBuildTool\Executors\ExecutorFactory.cs")
}

$executorSource = Join-Path $PSScriptRoot "UccBuildExecutor.cs"           # in a package
if (-not (Test-Path $executorSource)) {
    $executorSource = Join-Path $PSScriptRoot "ubt\UccBuildExecutor.cs"  # in this repository
}
if (-not $Engine) {
    $dir = (Resolve-Path $PSScriptRoot).Path
    while ($dir -and -not (Test-EngineRoot $dir)) { $dir = Split-Path $dir -Parent }
    if ($dir) { $Engine = $dir } else { $Engine = Join-Path $PSScriptRoot "..\..\engine" }
}
if (-not (Test-EngineRoot $Engine)) { throw "No UnrealBuildTool source under $Engine; pass -Engine <the folder that holds Engine\>" }
$Engine = (Resolve-Path $Engine).Path
$factory = Join-Path $Engine "Engine\Source\Programs\UnrealBuildTool\Executors\ExecutorFactory.cs"
$sourceDir = Join-Path $Engine "Engine\Restricted\UnrealCompiler\Source\Programs\UnrealBuildTool"

# The line added to each method, and how it is found again (older installs used the same marker).
$marker = "// UnrealCompiler: ucc-build executor"
$hook = "`t`t{ ActionExecutor? uccBuild = UccBuildExecutor.TryCreate(targetDescriptors, logger); if (uccBuild != null) { return uccBuild; } } $marker"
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
    # Source control may have left the file read-only (Perforce does).
    Set-ItemProperty -LiteralPath $factory -Name IsReadOnly -Value $false
    [System.IO.File]::WriteAllText($factory, $updated, (New-Object System.Text.UTF8Encoding($text.StartsWith([char]0xFEFF))))
}

# Earlier installs copied the binaries into the engine; the package replaces that.
$oldBin = Join-Path $Engine "Engine\Binaries\Win64\UnrealCompiler"
if (Test-Path $oldBin) { Remove-Item -Recurse -Force $oldBin }

if ($Uninstall) {
    $restricted = Join-Path $Engine "Engine\Restricted\UnrealCompiler"
    if (Test-Path $restricted) { Remove-Item -Recurse -Force $restricted }
    Write-Host "Removed the UnrealCompiler executor from $Engine"
} else {
    New-Item -ItemType Directory -Force $sourceDir | Out-Null
    $target = Join-Path $sourceDir "UccBuildExecutor.cs"
    if (Test-Path $target) { Set-ItemProperty -LiteralPath $target -Name IsReadOnly -Value $false }
    Copy-Item $executorSource $target -Force
    Write-Host "Installed the UnrealCompiler executor into $Engine"
    Write-Host "UBT uses it when it finds a package: <project>\ThirdParty\UnrealCompiler, <project>\Source\ThirdParty\UnrealCompiler,"
    Write-Host "$Engine\ThirdParty\UnrealCompiler or $Engine\Engine\Source\ThirdParty\UnrealCompiler (or UCC_ROOT)."
}

if (-not $SkipUbtBuild) {
    Write-Host "Rebuilding UnrealBuildTool"
    & cmd /c (Join-Path $Engine "Engine\Build\BatchFiles\BuildUBT.bat")
    if ($LASTEXITCODE -ne 0) { throw "BuildUBT.bat failed with exit code $LASTEXITCODE" }
}
