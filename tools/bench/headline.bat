@echo off
rem Runs headline.py with the first Python it finds:
rem   1. %UC_PYTHON% if set
rem   2. the Python bundled with the engine (exists after Setup.bat)
rem   3. the py launcher, then python on PATH
setlocal
set "HERE=%~dp0"
if defined UC_PYTHON goto run
if not defined UC_ENGINE_ROOT set "UC_ENGINE_ROOT=%HERE%..\..\engine"
set "UC_PYTHON=%UC_ENGINE_ROOT%\Engine\Binaries\ThirdParty\Python3\Win64\python.exe"
if exist "%UC_PYTHON%" goto run
rem (From UE 5.9 under a version folder: Python3\3.13\Win64.)
for /d %%V in ("%UC_ENGINE_ROOT%\Engine\Binaries\ThirdParty\Python3\3.*") do (
    if exist "%%V\Win64\python.exe" set "UC_PYTHON=%%V\Win64\python.exe"
)
if exist "%UC_PYTHON%" goto run
where py >nul 2>nul
if not errorlevel 1 (
    set "UC_PYTHON=py"
    set "UC_PYARGS=-3"
    goto run
)
set "UC_PYTHON=python"
:run
"%UC_PYTHON%" %UC_PYARGS% "%HERE%headline.py" %*
exit /b %ERRORLEVEL%
