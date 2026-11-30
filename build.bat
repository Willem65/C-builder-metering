@echo off
call "C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\rsvars.bat"
cd /d "%~dp0"
rem include and library paths normally come from the IDE; msbuild picks them up from the environment
set BDSLIB=%BDS%\lib
set IncludePath=%BDS%\include\windows\rtl;%BDS%\include\windows\vcl;%BDS%\include\windows\crtl;%BDS%\include\windows\sdk;%BDS%\include\dinkumware64
set ILINK_LibraryPath=%BDS%\lib\win32c\release;%BDS%\lib\win32\release;%BDS%\lib\win32c\release\psdk;%~dp0
msbuild ProjectMeters.cbproj /t:Rebuild /p:Config=Release /p:Platform=Win32 /p:UsePackages=false /p:DynamicRTL=false /v:minimal
