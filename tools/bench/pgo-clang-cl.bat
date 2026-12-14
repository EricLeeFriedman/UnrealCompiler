@echo off
rem Builds the shipping frontend with clang-cl (ThinLTO, -O3) and profile-guided optimization.
rem   tools\bench\pgo-clang-cl.bat <training jobs file> [build dir, default build\pgo-clang-cl]
rem Needs Visual Studio (x64 tools) and LLVM (clang-cl, lld-link, llvm-profdata) installed. Train on
rem editor unity jobs (a full_build.py plan writes them); see pgo.py.
setlocal
if "%PYTHON%"=="" set "PYTHON=python"
set "BUILD=%~2"
if "%BUILD%"=="" set "BUILD=build\pgo-clang-cl"
set "LLVM=%ProgramFiles%\LLVM\bin"
rem vcvars64.bat finds the installation with vswhere, which is not always on PATH.
set "PATH=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer;%LLVM%;%PATH%"
for /f "usebackq delims=" %%i in (`vswhere -latest -products * -property installationPath`) do set "VS=%%i"
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
cd /d "%~dp0..\.."
"%PYTHON%" tools\bench\pgo.py --preset shipping-clang-cl --build-dir "%BUILD%" --jobs "%~1" --llvm-profdata "%LLVM%\llvm-profdata.exe"
