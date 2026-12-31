@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"
set "IncludeFile1Name=DUU-Launcher_Info.conf"
set "IncludeFile1=..\Configs\%IncludeFile1Name%"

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

echo Windows-ZIP %DUU_Version% && echo.
goto CompressingProc

REM Compressing process.
:CompressingProc
REM Define paths relative to the script location.
set "SourceDir=%~dp0.."
set "StagingDir=%~dp0..\TempReleaseWin"
set "ConfigsDir=%StagingDir%\Configs"
set "ZipFolder=%~dp0..\Releases"
set "ZipFile=%ZipFolder%\DUU_%DUU_Version%-Windows.zip"

echo Cleaning release folder...
for %%f in ("%ZipFolder%\DUU_*-Windows.zip") do (
	echo Removing old ZIP: "%%~nxf"...
	del "%%f" /f /q
)

echo Preparing release folder...
if exist "%StagingDir%" rmdir /s /q "%StagingDir%"
robocopy "%SourceDir%" "%StagingDir%" /E /XF *.conf *.lnk DUU-Linux.sh /XD TempReleaseWin TempReleaseLinux Releases .git Linux Configs

echo Including all '.example' files in release...
if not exist "%ConfigsDir%" mkdir "%ConfigsDir%"
for %%f in ("..\Configs\*.example") do (
	if exist "%%f" copy "%%f" "%ConfigsDir%\" >nul
)

echo Including '%VariablesFileName%' and '%IncludeFile1Name%' in release...
if not exist "%ConfigsDir%" mkdir "%ConfigsDir%"
copy "%VariablesFile%" "%ConfigsDir%" >nul
copy "%IncludeFile1%" "%ConfigsDir%" >nul

echo. && echo Compressing into .zip file...
REM Create the output directory if it doesn't exist.
if not exist "%ZipFolder%" mkdir "%ZipFolder%"

REM Use PowerShell to compress the staging contents.
powershell -NoProfile -Command "Compress-Archive -Path (Join-Path $env:StagingDir '*') -DestinationPath $env:ZipFile -Force"

echo.
echo Cleaning up temporary folders...
rmdir /s /q "%StagingDir%"
goto End

REM End.
:End
endlocal
echo. && echo Done! && echo The release is ready inside the "Releases" folder.
pause & exit
