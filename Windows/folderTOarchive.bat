@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM Admin check.
fltmc >nul 2>&1 && (
	echo Run this utility without Administrator rights. && echo.
	pause & exit /b 1
)

REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"

REM Configs.
if exist "%VariablesFile%" (
	for /f "usebackq eol=# tokens=1,2 delims==" %%A in ("%VariablesFile%") do (
		set "k=%%~A"
		set "v=%%~B"
		if /i "!k!"=="folderTOarchive_Version" set "folderTOarchive_Version=!v!"
	)
) else (
	echo Warning: File not found at '%VariablesFile%'! && echo Check if there is that file or download it from the repository! && echo.
)

echo folderTOarchive v%folderTOarchive_Version% && echo.
goto UserInput

REM User input.
:UserInput
set /p "SourceDir=Enter the directory path to archive: (e.g. Path\To\Folder) "
set /p "ArchivePath=Enter the destination .ZIP path (e.g. Path\To\File.zip): "
set "SourceDir=%SourceDir:"=%"
set "ArchivePath=%ArchivePath:"=%"
goto Check

REM Check.
:Check
if "%SourceDir%"=="" goto EmptyDir
if "%ArchivePath%"=="" goto EmptyDir
goto Clean

REM Empty directory.
:EmptyDir
echo No valid directory or output path was provided.
goto End

REM Clean up potential old file.
:Clean
if not exist "%SourceDir%\" (
	echo [ERROR] Source directory not found.
	goto End
)
if exist "%ArchivePath%" goto ConfirmOverwrite
goto Compress

:ConfirmOverwrite
set "Ow="
set /p "Ow='%ArchivePath%' exists. Overwrite? (y/N) "
if /i not "%Ow%"=="Y" (
	echo Cancelled.
	goto End
)
goto Compress

REM Compress.
:Compress
echo Compressing files...
powershell -NoProfile -Command "Compress-Archive -LiteralPath $env:SourceDir -DestinationPath $env:ArchivePath -Force"
if %errorlevel% EQU 0 (
	echo. && echo Success! Created: "%ArchivePath%"
) else (
	echo. && echo [ERROR] An error occurred during compression.
)
goto End

REM End.
:End
endlocal
echo. && echo Done!
pause
