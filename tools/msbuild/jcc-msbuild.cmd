@echo off
rem Builds a Visual Studio solution or project with our compiler, every project's compiles first:
rem
rem     jcc-msbuild <solution> /p:Configuration=Release /p:Platform=x64
rem
rem Takes msbuild's arguments, in a Visual Studio developer prompt. MSBuild starts a project when the projects it refers to
rem are done, so the compiles of one wait for the links and the code generators of others. The first of the two builds here
rem compiles in every project without that wait. What it cannot compile yet, a source that includes a header another project
rem generates, it leaves, so its errors are not shown. The second is the whole build: it finds those objects up to date,
rem compiles the rest and links, and its result is the result. docs/msbuild.md says more.
setlocal
set "JCC_ARGS=%* /m /nologo"
if not defined ForceImportAfterCppTargets set "ForceImportAfterCppTargets=%~dp0jcc.targets"
rem (With a target asked for, "/t:Clean", there is only that.)
echo %* | findstr /i /r /c:"[/-]t:" /c:"[/-]target:" >nul || msbuild %JCC_ARGS% /t:ClCompile /noconsolelogger
msbuild %JCC_ARGS%
exit /b %errorlevel%
