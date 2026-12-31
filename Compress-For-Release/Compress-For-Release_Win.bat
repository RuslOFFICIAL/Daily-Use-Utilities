@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"

REM Configs.
if exist "%VariablesFile%" (
	for /f "usebackq eol=# tokens=1,2 delims==" %%A in ("%VariablesFile%") do (
		set "k=%%~A"
		set "v=%%~B"
		if /i "!k!"=="DUU_Version" set "DUU_Version=!v!"
	)
) else (
	echo Warning: File not found at '%VariablesFile%'! && echo Check if there is that file or download it from the repository! && echo.
)

echo Compress-For-Release_Win %DUU_Version% && echo.

REM Run files.
start "" "%~dp0Windows-ZIP.bat"
start "" "%~dp0Linux-TARGZ.sh"

REM End.
echo. && echo Done!
pause
