@echo off
chcp 65001 >nul
setlocal

set "HERE=%~dp0"
set "PYTHONUTF8=1"
set "SRC=%HERE%Script.pvf"
set "OUT=%HERE%Script_tool_openable_classicrot.pvf"

if not "%~1"=="" set "SRC=%~1"
if not "%~2"=="" set "OUT=%~2"
set "SUMMARY=%~dpn2.summary.json"
if "%~2"=="" set "SUMMARY=%HERE%Script_tool_openable_classicrot.summary.json"
if not "%~3"=="" set "SUMMARY=%~3"

if "%SRC%"=="" (
echo [ERROR] SRC is empty.
pause
exit /b 1
)
if "%OUT%"=="" (
echo [ERROR] OUT is empty.
pause
exit /b 1
)
if /I "%SRC%"=="%OUT%" (
echo [ERROR] Output path must differ from input path.
echo [SRC] %SRC%
echo [OUT] %OUT%
pause
exit /b 1
)
if not exist "%SRC%" (
echo [ERROR] Source PVF not found:
echo %SRC%
pause
exit /b 1
)

where python >nul 2>nul
if errorlevel 1 (
echo [ERROR] python not found in PATH
pause
exit /b 1
)

echo [SRC] %SRC%
echo [OUT] %OUT%
echo [SUMMARY] %SUMMARY%
echo.
python "%HERE%pvf_codec_converter.py" convert --src "%SRC%" --out "%OUT%" --input-codec auto --output-codec classic-rot --force --summary "%SUMMARY%"
if errorlevel 1 (
echo.
echo [FAILED]
pause
exit /b 1
)

echo.
echo [DONE] Converted PVF written:
echo %OUT%
echo [SUMMARY]
echo %SUMMARY%
pause
