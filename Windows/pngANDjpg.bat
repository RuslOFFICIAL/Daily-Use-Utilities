@echo off
cd /d "%~dp0"
setlocal

REM Variables.
set "VariablesFileName=Variables.conf"
set "VariablesFile=..\Configs\%VariablesFileName%"

REM Configs.
if exist "%VariablesFile%" (
	for /f "usebackq eol=# tokens=1,2 delims==" %%A in ("%VariablesFile%") do set "%%A=%%~B"
) else (
	echo Warning: File not found at '%VariablesFile%'! & echo Check if there is that file or download it from the repository! & echo.
)

echo pngANDjpg v%pngANDjpg_Version% & echo.

REM Check if Pillow is installed.
python -c "import PIL" >nul 2>&1
if %errorlevel% NEQ 0 (
	echo Pillow not found. Attempting installation...
	python -m pip install Pillow & echo.
)

:Menu
REM Images convertation choice.
echo 1. PNG to JPG & echo 2. JPG to PNG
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
	python -c "from PIL import Image; im=Image.open(r'%%f').convert('RGBA'); bg=Image.new('RGBA',im.size,(255,255,255,255)); bg.alpha_composite(im); bg.convert('RGB').save(r'%OutputDir%\%%~nf.%target%')"
)
goto End

:EmptyDir
echo No valid directory was provided.
goto End

REM End.
:End
endlocal
echo. & echo Done!
pause
