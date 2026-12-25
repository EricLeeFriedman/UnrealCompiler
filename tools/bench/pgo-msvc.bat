@echo off
rem Builds the shipping frontend with MSVC (/GL /LTCG) and profile-guided optimization.
rem   tools\bench\pgo-msvc.bat [training jobs file, "" for our own public files] [build dir, default build\pgo-msvc]
rem tools\bench\pgo-clang-cl.bat builds a faster frontend; this one is for comparison.
setlocal
set "JOBS="
if not "%~1"=="" set JOBS=--jobs "%~1"
if "%PYTHON%"=="" set "PYTHON=python"
set "BUILD=%~2"
if "%BUILD%"=="" set "BUILD=build\pgo-msvc"
set "PATH=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer;%PATH%"
for /f "usebackq delims=" %%i in (`vswhere -latest -products * -property installationPath`) do set "VS=%%i"
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
cd /d "%~dp0..\.."
"%PYTHON%" tools\bench\pgo.py --compiler cl --build-dir "%BUILD%" %JOBS%
