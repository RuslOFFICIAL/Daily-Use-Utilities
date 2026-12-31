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
		if /i "!k!"=="pngANDjpg_Version" set "pngANDjpg_Version=!v!"
	)
) else (
	echo Warning: File not found at '%VariablesFile%'! && echo Check if there is that file or download it from the repository! && echo.
)

echo pngANDjpg v%pngANDjpg_Version% && echo.

REM Check if Pillow is installed.
python -c "import PIL" >nul 2>&1 || (
	echo Missing package. Run: python -m pip install --user Pillow
	pause & exit /b 1
)

:Menu
REM Images convertation choice.
echo 1. PNG to JPG && echo 2. JPG to PNG
set /p choice="Insert the choice (1, 2): "

if "%choice%"=="1" (
	set "ext=png"
	set "target=jpg"
	goto UserInput
) else if "%choice%"=="2" (
	set "ext=jpg"
	set "target=png"
	goto UserInput
) else (
	goto Menu
)

REM User input.
:UserInput
set /p InputDir="Enter source directory with images (e.g. C:\Path\To\Input-Folder): "
set /p OutputDir="Enter output directory for converted images (e.g. C:\Path\To\Output-Folder): "
set "InputDir=%InputDir:"=%"
set "OutputDir=%OutputDir:"=%"

REM Check directories.
if "%InputDir%"=="" goto EmptyDir
if not exist "%InputDir%\" goto EmptyDir
if not exist "%OutputDir%" (
	echo Creating output directory...
	mkdir "%OutputDir%"
)

goto Convert

REM Convertation.
:Convert
echo Converting ".%ext%" to ".%target%"...

for %%f in ("%InputDir%\*.%ext%") do (
	echo Converting "%%~nxf"...
	python -c "import sys; from PIL import Image; im=Image.open(sys.argv[1]).convert('RGBA'); bg=Image.new('RGBA',im.size,(255,255,255,255)); bg.alpha_composite(im); bg.convert('RGB').save(sys.argv[2])" "%%f" "%OutputDir%\%%~nf.%target%"
)
goto End

:EmptyDir
echo No valid directory was provided.
goto End

REM End.
:End
endlocal
echo. && echo Done!
pause
