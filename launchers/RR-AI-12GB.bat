@echo off
REM ============================================================
REM  RENEWABLE REVOLT AI  -  12 GB build (full)
REM  build 2026-11-13   (adds --alias model names; + engine-start failure detection)
REM  Text/vision -> llama-server (port 8080)
REM  Images      -> sd-server    (port 7860)
REM ============================================================
title Renewable Revolt AI
cd /d "%~dp0"

set "LLAMA=C:\Users\Public\RenewableRevolt\llama\llama-server.exe"
set "M=C:\Users\Public\RenewableRevolt\models"
set "LWEBUI=C:\Users\Public\RenewableRevolt\llama\webui"
set "SDBIN=C:\Users\Public\RenewableRevolt\sd\bin\sd-server.exe"
set "SDM=C:\Users\Public\RenewableRevolt\sd\models"
set "ZVAE=%SDM%\zimage\ae_bf16.safetensors"
set "ZLLM=%SDM%\zimage\qwen_3_4b-Q8_0.gguf"
set "RRUI=C:\Users\Public\RenewableRevolt\sd\rr-image-ui.html"

:menu
cls
echo ===========================================================
echo    RENEWABLE REVOLT AI  (12 GB)
echo -----------------------------------------------------------
echo    TEXT and VISION   (opens 127.0.0.1:8080)
echo      [1] Quick              - Bonsai 8B
echo      [2] Assistant + Vision - Bonsai 2 27B
echo      [3] Coding             - Qwen2.5-Coder 14B
echo.
echo    IMAGES            (opens Image Studio menu)
echo      [4] Image Studio       - make images
echo ===========================================================
echo   build 2026-11-13
echo.
choice /c 1234 /n /m "Press 1-4: "
set "sel=%errorlevel%"
echo.
echo   [you pressed %sel%]
if "%sel%"=="4" goto imagemenu
if "%sel%"=="3" goto coder
if "%sel%"=="2" goto assistant
if "%sel%"=="1" goto quick
goto menu

:quick
echo   ^> Launching TEXT engine on 8080 : Bonsai 8B
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-Engine text 8080" /min "%LLAMA%" -m "%M%\Bonsai-8B-Q1_0.gguf" --alias "Bonsai 8B" --path "%LWEBUI%" --host 127.0.0.1 --port 8080 -ngl 99 -c 8192 --parallel 1
goto open8080

:coder
echo   ^> Launching TEXT engine on 8080 : Qwen2.5-Coder 14B
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-Engine text 8080" /min "%LLAMA%" -m "%M%\qwen2.5-coder-14b-instruct-q4_k_m.gguf" --alias "Qwen2.5-Coder 14B" --path "%LWEBUI%" --host 127.0.0.1 --port 8080 -ngl 99 -c 8192 --parallel 1
goto open8080

:assistant
echo   ^> Launching TEXT engine on 8080 : Bonsai 2 27B (vision)
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-Engine text 8080" /min "%LLAMA%" -m "%M%\Ternary-Bonsai-2-27B-PTQ1_0.gguf" --alias "Bonsai 2 27B" --mmproj "%M%\Ternary-Bonsai-2-27B-mmproj-Q8_0.gguf" --path "%LWEBUI%" --host 127.0.0.1 --port 8080 -ngl 99 -fa on -c 16384 --parallel 1 --no-mmproj-offload --jinja --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.05 --image-max-tokens 1024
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
echo      [2] Realistic Vision   photoreal
echo    SDXL     (high detail):
echo      [3] SDXL base          balanced, all-purpose
echo      [4] Juggernaut XL      photoreal
echo    Z-Image Turbo  (premium):
echo      [5] Z-Image            best quality, slower
echo.
echo      [0] Back
echo ===========================================================
echo   build 2026-11-13
echo.
choice /c 123450 /n /m "Press 0-5: "
set "isel=%errorlevel%"
echo.
echo   [you pressed %isel% in image menu]
if "%isel%"=="6" goto menu
if "%isel%"=="5" goto zq51
if "%isel%"=="4" goto jugg
if "%isel%"=="3" goto sdxl
if "%isel%"=="2" goto realvis
if "%isel%"=="1" goto ds8
goto imagemenu

:ds8
echo   ^> Launching IMAGE engine on 7860 : DreamShaper 8
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" -m "%SDM%\sd15\DreamShaper_8_pruned.safetensors" --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
goto open7860

:realvis
echo   ^> Launching IMAGE engine on 7860 : Realistic Vision
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" -m "%SDM%\sd15\Realistic_Vision_V6.0_NV_B1.safetensors" --vae "%SDM%\sd15\vae-ft-mse-840000-ema-pruned.safetensors" --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
goto open7860

:sdxl
echo   ^> Launching IMAGE engine on 7860 : SDXL base
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" -m "%SDM%\sdxl\sd_xl_base_1.0.safetensors" --vae "%SDM%\sdxl\sdxl_vae.safetensors" --offload-to-cpu --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
goto open7860

:jugg
echo   ^> Launching IMAGE engine on 7860 : Juggernaut XL
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" -m "%SDM%\sdxl\Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors" --vae "%SDM%\sdxl\sdxl_vae.safetensors" --offload-to-cpu --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
goto open7860

:zq51
echo   ^> Launching IMAGE engine on 7860 : Z-Image Turbo
taskkill /f /im sd-server.exe >nul 2>&1 & taskkill /f /im llama-server.exe >nul 2>&1
start "RR-ImageEngine 7860" /min "%SDBIN%" --diffusion-model "%SDM%\zimage\z_image_turbo-Q5_1.gguf" --vae "%ZVAE%" --llm "%ZLLM%" --offload-to-cpu --diffusion-fa --serve-html-path "%RRUI%" --listen-ip 127.0.0.1 --listen-port 7860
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
