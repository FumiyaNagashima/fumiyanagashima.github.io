@echo off
setlocal
cd /d "%~dp0"
set "Q="
for %%I in (quarto.exe) do set "Q=%%~$PATH:I"
if not defined Q if exist "%ProgramFiles%\Quarto\bin\quarto.exe" set "Q=%ProgramFiles%\Quarto\bin\quarto.exe"
if not defined Q if exist "%LOCALAPPDATA%\Programs\Quarto\bin\quarto.exe" set "Q=%LOCALAPPDATA%\Programs\Quarto\bin\quarto.exe"
if not defined Q if exist "%LOCALAPPDATA%\Quarto\bin\quarto.exe" set "Q=%LOCALAPPDATA%\Quarto\bin\quarto.exe"
if not defined Q (
 echo Quarto not found. Try where.exe quarto in PowerShell.
 echo See START-JA.txt for help.
 pause
 exit /b 1
)
"%Q%" render
if errorlevel 1 (
 echo Please check the message above.
 pause
 exit /b 1
)
echo Done. Open docs\index.html to review.
pause
