@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"
set "CommandsFileName=DUU-Launcher_Info.conf"
set "CommandsFile=..\Configs\%CommandsFileName%"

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

if not exist "%CommandsFile%" (
	echo [ERROR]: File not found at '%CommandsFile%'^^! && echo Check if there is that file or follow the instruction in '%CommandsFile%.example'^^! && echo.
	pause & exit /b 1
)

:Menu
echo DUU-Launcher v%DUU_Version% && echo.

set "ValidKeys="
set "FormattedKeys="
set "Count=0"

for /f "usebackq tokens=1,2,3 delims=|" %%A in ("%CommandsFile%") do (
	set "Key=%%A"
	set "Label=%%B"
	set "Script=%%C"
	
	if "!Key:~0,1!" neq "#" if "!Key!" neq "" (
		echo [!Key!] !Label!
		set "Key_!Key!=!Script!"
		set "ValidKeys=!ValidKeys!!Key!"
		if defined FormattedKeys (
			set "FormattedKeys=!FormattedKeys!, !Key!"
		) else (
			set "FormattedKeys=!Key!"
		)
		set /a "Count+=1"
	)
)

if %Count%==0 (
	echo [ERROR]: No options found in '%CommandsFileName%'. && echo.
	pause & exit /b 1
)

echo.
:Ask
set "UserChoice="
set /p "UserChoice=Enter the choice (!FormattedKeys!): "
set "SelectedScript="
for /f "usebackq tokens=1,2,3 delims=|" %%A in ("%CommandsFile%") do (
	if "%%A"=="!UserChoice!" set "SelectedScript=%%C"
)
if not defined SelectedScript (
	echo Invalid choice, please try again.
	goto Ask
)

if /i "!SelectedScript!"=="Exit" goto End

REM Run script.
:RunScript
echo. && echo Running "!SelectedScript!.bat"... && echo.
set "ScriptPath=%~dp0!SelectedScript!.bat"

if exist "%ScriptPath%" (
	call "%ScriptPath%"
	echo. && echo Done^^!
) else (
	echo [ERROR]: Could not find script at '%ScriptPath%'^^!
)

echo. && pause
cls
goto Menu

REM End.
:End
echo Exiting...
endlocal & exit /b 0
