@echo off
call "C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\rsvars.bat"
cd /d "%~dp0"
rem include and library paths normally come from the IDE; msbuild picks them up from the environment
set BDSLIB=%BDS%\lib
set IncludePath=%BDS%\include\windows\rtl;%BDS%\include\windows\vcl;%BDS%\include\windows\crtl;%BDS%\include\windows\sdk;%BDS%\include\dinkumware64
set ILINK_LibraryPath=%BDS%\lib\win32c\release;%BDS%\lib\win32\release;%BDS%\lib\win32c\release\psdk;%~dp0
rem start from an empty output folder (msbuild Rebuild loses the project .res)
if exist Win32\Release rmdir /s /q Win32\Release
msbuild ProjectMeters.cbproj /t:Build /p:Config=Release /p:Platform=Win32 /p:UsePackages=false /p:DynamicRTL=false /v:minimal || exit /b 1
rem the command-line build leaves out the manifest: add it (themed controls = smooth meter bars)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0embed-manifest.ps1" -Exe "%~dp0Win32\Release\ProjectMeters.exe" -Manifest "%~dp0app.manifest" || exit /b 1
