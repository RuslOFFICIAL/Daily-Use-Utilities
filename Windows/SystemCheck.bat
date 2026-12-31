@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM Admin check.
fltmc >nul 2>&1 || (
	echo Failure: This script must be run as an Administrator. && echo.
	pause & exit /b 1
)
goto GR

REM Getting ready.
:GR
REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"

REM Configs.
if exist "%VariablesFile%" (
	for /f "usebackq eol=# tokens=1,2 delims==" %%A in ("%VariablesFile%") do (
		set "k=%%~A"
		set "v=%%~B"
		if /i "!k!"=="SystemCheck_Version" set "SystemCheck_Version=!v!"
	)
) else (
	echo Warning: File not found at '%VariablesFile%'! && echo Check if there is that file or download it from the repository! && echo.
)

echo SystemCheck v%SystemCheck_Version% && echo.
goto Confirm

REM Confirmation.
:Confirm
set /p "Confirmation=Run this script? (y/N) "
if /i not "%Confirmation%"=="Y" (
	echo. && echo Operation cancelled by user. && echo.
	pause & exit /b
)
goto Check

REM Check.
:Check
echo Running command "DISM /Online /Cleanup-Image /RestoreHealth"...
DISM /Online /Cleanup-Image /RestoreHealth

echo. && echo Running command "sfc /scannow"...
sfc /scannow
goto End

:End
endlocal
echo. && echo Done!
pause
