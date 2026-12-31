@echo off
setlocal
cd /d "%~dp0"

REM Main process.
for %%f in ("%~dp0Windows\DUU-Launcher_Windows.bat") do (
	echo Running file: %%~nxf... && echo.
	start "" "%%f"
)
