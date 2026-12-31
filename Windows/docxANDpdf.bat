@echo off
cd /d "%~dp0"
setlocal enabledelayedexpansion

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
		if /i "!k!"=="docxANDpdf_Version" set "docxANDpdf_Version=!v!"
	)
) else (
	echo Warning: File not found at '%VariablesFile%'! && echo Check if there is that file or download it from the repository! && echo.
)

echo docxANDpdf v%docxANDpdf_Version% && echo.
goto Choice

REM Choice.
:Choice
echo 1. DOCX to PDF && echo 2. PDF to DOCX
set /p choicev="Insert the choice (1, 2): "
goto UserInput

REM User input.
:UserInput
set /p InputDir="Enter the source directory with input files (e.g. C:\Path\To\Input-Folder): "
set /p OutputDir="Enter the output directory for output files (e.g. C:\Path\To\Output-Folder): "
set "InputDir=%InputDir:"=%"
set "OutputDir=%OutputDir:"=%"

goto CheckDir

REM Check directory.
:CheckDir
if "%InputDir%"=="" goto EmptyDir
if not exist "%InputDir%\" goto EmptyDir
if not exist "%OutputDir%" (
	echo Creating output directory...
	mkdir "%OutputDir%"
)

goto CheckChoice

REM Empty directory.
:EmptyDir
echo No valid directory was provided.
goto End

REM Check choice.
:CheckChoice
if "%choicev%"=="1" (
	goto docxtopdf
) else if "%choicev%"=="2" (
	goto pdftodocx
) else (
	goto Choice
)



REM docxTOpdf
:docxtopdf

REM Check if docx2pdf is available.
where docx2pdf >nul 2>&1 || (
	echo Missing command. Run: python -m pip install docx2pdf
	pause & exit /b 1
)

REM Convert docxTOpdf.
:Convert1
for %%f in ("%InputDir%\*.docx") do (
	echo Processing: %%~nxf
	docx2pdf "%%f" "%OutputDir%\%%~nf.pdf"
)
goto End


REM pdfTOdocx
:pdftodocx

REM Check if pdf2docx is installed and available in the system PATH.
python -c "import pdf2docx" >nul 2>&1 || (
	echo Missing package. Run: python -m pip install --user pdf2docx
	pause & exit /b 1
)

REM Convert pdfTOdocx.
:Convert2
for %%f in ("%InputDir%\*.pdf") do (
	echo Processing: %%~nxf
	python -c "import sys; from pdf2docx import Converter; cv = Converter(sys.argv[1]); cv.convert(sys.argv[2]); cv.close()" "%%f" "%OutputDir%\%%~nf.docx"
)
goto End



REM End.
:End
endlocal
echo. && echo Done!
pause
