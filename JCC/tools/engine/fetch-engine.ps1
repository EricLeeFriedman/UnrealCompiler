<#
.SYNOPSIS
  Fetches the pinned Unreal Engine commit and pulls its dependencies.

.DESCRIPTION
  Reads tools/engine/engine.lock.json, then:
    1. creates (or reuses) a git checkout at -Dest,
    2. fetches exactly the pinned commit (shallow) and checks it out detached,
    3. runs Setup.bat (binary dependencies) and GenerateProjectFiles.bat (builds UBT).
  Engine source never enters this repository; /engine/ is gitignored.

  Prerequisite: your GitHub account is linked to your Epic account, and the
  repo in the lock file is your private fork of EpicGames/UnrealEngine.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File tools\engine\fetch-engine.ps1
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File tools\engine\fetch-engine.ps1 -Dest D:\UE58
  (then set UC_ENGINE_ROOT=D:\UE58 so the benchmark finds it)
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File tools\engine\fetch-engine.ps1 -Check
#>
[CmdletBinding()]
param(
    # Where the engine lives. Short paths avoid Windows path-length trouble.
    [string]$Dest = $(if ($env:UC_ENGINE_ROOT) { $env:UC_ENGINE_ROOT } else { Join-Path $PSScriptRoot '..\..\engine' }),
    # Only report whether -Dest is at the pinned commit.
    [switch]$Check,
    # Check out the pinned commit even if the checkout has local changes.
    [switch]$Force,
    [switch]$SkipSetup,
    [switch]$SkipProjectFiles
)

$ErrorActionPreference = 'Stop'
$lockPath = Join-Path $PSScriptRoot 'engine.lock.json'
$lock = Get-Content -Raw $lockPath | ConvertFrom-Json
$Dest = [System.IO.Path]::GetFullPath($Dest)

function Invoke-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed with exit code $LASTEXITCODE" }
}

if ($lock.repo -match '<' -or $lock.commit -match '^0+$') {
    Write-Error "engine.lock.json still has placeholders. Set 'repo' to your private fork of EpicGames/UnrealEngine and 'commit' to the 5.8 commit to pin (see docs/setup.md)."
}

$head = $null
if (Test-Path (Join-Path $Dest '.git')) {
    $head = (& git -C $Dest rev-parse HEAD 2>$null)
}

if ($Check) {
    if ($head -eq $lock.commit) { Write-Host "OK: $Dest is at pinned commit $($lock.commit)"; exit 0 }
    Write-Host "MISMATCH: $Dest is at '$head', pinned is $($lock.commit)"; exit 1
}

if (-not (Test-Path (Join-Path $Dest '.git'))) {
    Write-Host "Creating engine checkout at $Dest"
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    Invoke-Git -C $Dest init
    Invoke-Git -C $Dest remote add origin $lock.repo
} else {
    $remote = (& git -C $Dest remote get-url origin)
    if ($remote -ne $lock.repo) { Write-Warning "origin is $remote, lock file says $($lock.repo)" }
    $dirty = (& git -C $Dest status --porcelain --untracked-files=no)
    if ($dirty -and -not $Force) {
        Write-Error "Engine checkout has local changes. Commit or stash them, or pass -Force."
    }
}

if ($head -ne $lock.commit) {
    Write-Host "Fetching $($lock.commit) from $($lock.repo) (shallow)"
    Invoke-Git -C $Dest fetch --depth 1 origin $lock.commit
    $checkoutArgs = @('-C', $Dest, '-c', 'advice.detachedHead=false', 'checkout', '--detach')
    if ($Force) { $checkoutArgs += '--force' }
    Invoke-Git @checkoutArgs FETCH_HEAD
} else {
    Write-Host "Already at pinned commit $($lock.commit)"
}

Push-Location $Dest
try {
    if (-not $SkipSetup) {
        Write-Host "Running Setup.bat $($lock.setup_args -join ' ')"
        & cmd /c Setup.bat @($lock.setup_args)
        if ($LASTEXITCODE -ne 0) { throw "Setup.bat failed with exit code $LASTEXITCODE" }
    }
    if (-not $SkipProjectFiles) {
        Write-Host "Running GenerateProjectFiles.bat (also builds UnrealBuildTool)"
        & cmd /c GenerateProjectFiles.bat
        if ($LASTEXITCODE -ne 0) { throw "GenerateProjectFiles.bat failed with exit code $LASTEXITCODE" }
    }
} finally {
    Pop-Location
}

Write-Host "Engine ready at $Dest (commit $($lock.commit))."
if ($Dest -ne [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\engine'))) {
    Write-Host "Set UC_ENGINE_ROOT=$Dest so tools/bench finds it."
}
