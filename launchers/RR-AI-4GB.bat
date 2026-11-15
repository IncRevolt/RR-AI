@echo off
REM ============================================================
REM  RENEWABLE REVOLT AI  -  4 GB build
REM  build 2026-11-13   (+ engine-start detection + LibreWolf multi-path)
REM  Text  -> llama-server (port 8080)
REM  Image -> sd-server    (port 7860)
REM ============================================================
title Renewable Revolt AI
cd /d "%~dp0"

set "LLAMA=C:\Users\Public\RenewableRevolt\llama\llama-server.exe"
set "M=C:\Users\Public\RenewableRevolt\models"
set "LWEBUI=C:\Users\Public\RenewableRevolt\llama\webui"
set "SDBIN=C:\Users\Public\RenewableRevolt\sd\bin\sd-server.exe"
set "SDM=C:\Users\Public\RenewableRevolt\sd\models"
set "RRUI=C:\Users\Public\RenewableRevolt\sd\rr-image-ui.html"

:menu
cls
echo ===========================================================
echo    RENEWABLE REVOLT AI  (4 GB)
echo -----------------------------------------------------------
echo    TEXT      (opens 127.0.0.1:8080)
echo      [1] Quick          - Bonsai 8B
echo.
echo    IMAGES    (opens Image Studio menu)
echo      [2] Image Studio   - make images
echo ===========================================================
echo   build 2026-11-13
echo.
choice /c 12 /n /m "Press 1-2: "
set "sel=%errorlevel%"
echo.
echo   [you pressed %sel%]
if "%sel%"=="2" goto imagemenu
if "%sel%"=="1" goto quick
goto menu

:quick
echo   ^> Launching TEXT engine on 8080 : Bonsai 8B
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-Engine text 8080" /min "%LLAMA%" -m "%M%\Bonsai-8B-Q1_0.gguf" --alias "Bonsai 8B" --path "%LWEBUI%" --host 127.0.0.1 --port 8080 -ngl 99 -c 4096 --parallel 1
goto open8080

:open8080
echo   Starting text engine, please wait...
set /a tries=0
:w8
set /a tries+=1
if %tries% lss 3 goto chk8curl
tasklist /fi "imagename eq llama-server.exe" | find /i "llama-server.exe" >nul
if errorlevel 1 goto enginefail8
:chk8curl
curl.exe -s -m 2 -o nul http://127.0.0.1:8080
if not errorlevel 1 goto r8
if %tries% geq 120 goto r8
timeout /t 1 /nobreak >nul
goto w8
:enginefail8
echo.
echo   *** The TEXT engine stopped during startup. ***
echo   Most likely: not enough VRAM for this model, a missing .gguf,
echo   or an unsupported flag.  The minimized "RR-Engine text 8080"
echo   window has the exact reason - open it from the taskbar to read it.
echo   Tip: try a lighter menu item or a smaller model.
echo.
pause
goto menu
:r8
set "LW="
if exist "%ProgramFiles%\LibreWolf\librewolf.exe" set "LW=%ProgramFiles%\LibreWolf\librewolf.exe"
if not defined LW if exist "%LOCALAPPDATA%\LibreWolf\librewolf.exe" set "LW=%LOCALAPPDATA%\LibreWolf\librewolf.exe"
if not defined LW for %%I in (librewolf.exe) do if not "%%~$PATH:I"=="" set "LW=%%~$PATH:I"
if defined LW ( start "" "%LW%" "http://127.0.0.1:8080" ) else ( echo LibreWolf not found - opening default browser. ^& start "" "http://127.0.0.1:8080" )
exit

REM ====================  IMAGE STUDIO  ====================
:imagemenu
cls
echo ===========================================================
echo    RENEWABLE REVOLT AI  -  IMAGE STUDIO   (opens 127.0.0.1:7860)
echo    Pick an image model.  (The page sets the right options.)
echo.
echo    SD 1.5   (fast):
echo      [1] DreamShaper 8      versatile all-rounder
echo.
echo      [0] Back
echo ===========================================================
echo   build 2026-11-13
echo.
choice /c 10 /n /m "Press 0-1: "
set "isel=%errorlevel%"
echo.
echo   [you pressed %isel% in image menu]
if "%isel%"=="2" goto menu
if "%isel%"=="1" goto ds8
goto imagemenu

:ds8
echo   ^> Launching IMAGE engine on 7860 : DreamShaper 8
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" -m "%SDM%\sd15\DreamShaper_8_pruned.safetensors" --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
goto open7860

:open7860
echo   Loading the image model, please wait (first run is slower)...
set /a tries=0
:wi
set /a tries+=1
if %tries% lss 3 goto chk7curl
tasklist /fi "imagename eq sd-server.exe" | find /i "sd-server.exe" >nul
if errorlevel 1 goto enginefail7
:chk7curl
curl.exe -s -m 2 -o nul http://127.0.0.1:7860
if not errorlevel 1 goto ri
if %tries% geq 150 goto ri
timeout /t 2 /nobreak >nul
goto wi
:enginefail7
echo.
echo   *** The IMAGE engine stopped during startup. ***
echo   Most likely: not enough VRAM for this model, a missing model file,
echo   or a missing VAE.  The minimized "RR-ImageEngine 7860" window has
echo   the exact reason - open it from the taskbar to read it.
echo   Tip: try an SD 1.5 option (lighter) before SDXL or Z-Image.
echo.
pause
goto imagemenu
:ri
set "LW="
if exist "%ProgramFiles%\LibreWolf\librewolf.exe" set "LW=%ProgramFiles%\LibreWolf\librewolf.exe"
if not defined LW if exist "%LOCALAPPDATA%\LibreWolf\librewolf.exe" set "LW=%LOCALAPPDATA%\LibreWolf\librewolf.exe"
if not defined LW for %%I in (librewolf.exe) do if not "%%~$PATH:I"=="" set "LW=%%~$PATH:I"
if defined LW ( start "" "%LW%" "http://127.0.0.1:7860" ) else ( echo LibreWolf not found - opening default browser. ^& start "" "http://127.0.0.1:7860" )
exit
