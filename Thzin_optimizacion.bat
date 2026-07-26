@echo off
chcp 65001 >nul
cd /d "%~dp0"
setlocal EnableDelayedExpansion

:: Verificación de privilegios de Administrador
net session >nul 2>&1
if %errorLevel% neq 0 (
    cls
    for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
    echo.
    echo  %ESC%===================================================================================%ESC%
    echo  %ESC%                 [!] ACCESO DENEGADO - PRIVILEGIOS DE ADMINISTRADOR               %ESC%
    echo  %ESC%===================================================================================%ESC%
    echo.
    echo  %ESC% Este script requiere permisos de Administrador para ejecutarse correctamente pendejillo cfff.%ESC%
    echo  %ESC% Por favor, haz clic derecho sobre el archivo y selecciona:%ESC%
    echo.
    echo  %ESC%  [^>] Ejecutar como administrador tontillo%ESC%
    echo.
    echo  %ESC%===================================================================================%ESC%
    echo  %ESC% Cerrando ventana en 10 segundos... por tu culpilla cff%ESC%
    echo  %ESC%===================================================================================%ESC%
    echo.
    timeout /t 10 /nobreak >nul
    exit
)

for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

title Optimizador de Rendimiento PC
color 0A

:menu
cls
echo.
echo ▄▄▄█████▓ ██░ ██ ▒███████▒ ██▓ ███▄    █     ███▄    █  ▒█████      ██▓    ▄▄▄        ▄████     ███▄ ▄███▓ ▒█████   ██▀███  ▓█████      █████▒██▓███    ██████ 
echo ▓  ██▒ ▓▒▓██░ ██▒▒ ▒ ▒ ▄▀░▓██▒ ██ ▀█   █     ██ ▀█   █ ▒██▒  ██▒   ▓██▒   ▒████▄     ██▒ ▀█▒   ▓██▒▀█▀ ██▒▒██▒  ██▒▓██ ▒ ██▒▓█   ▀    ▓██   ▒▓██░  ██▒▒██    ▒ 
echo ▒ ▓██░ ▒░▒██▀▀██░░ ▒ ▄▀▒░ ▒██▒▓██  ▀█ ██▒   ▓██  ▀█ ██▒▒██░  ██▒   ▒██░   ▒██  ▀█▄  ▒██░▄▄▄░   ▓██    ▓██░▒██░  ██▒▓██ ░▄█ ▒▒███      ▒████ ░▓██░ ██▓▒░ ▓██▄   
echo ░ ▓██▓ ░ ░▓█ ░██   ▄▀▒   ░░██░▓██▒  ▐▌██▒   ▓██▒  ▐▌██▒▒██   ██░   ▒██░   ░██▄▄▄▄██ ░▓█  ██▓   ▒██    ▒██ ▒██   ██░▒██▀▀█▄  ▒▓█  ▄    ░▓█▒  ░▒██▄█▓▒ ▒  ▒   ██▒
echo   ▒██▒ ░ ░▓█▒░██▓▒███████▒░██░▒██░   ▓██░   ▒██░   ▓██░░ ████▓▒░   ░██████▒▓█   ▓██▒░▒▓███▀▒   ▒██▒   ░██▒░ ████▓▒░░██▓ ▒██▒░▒████▒   ░▒█░   ▒██▒ ░  ░▒██████▒▒
echo   ▒ ░░    ▒ ░▒░▒░▒▒ ▓░▒░▒░▓  ░ ▒░   ▒ ▒    ░ ▒░   ▒ ▒ ░ ▒░▒░▒░    ░ ▒░▓  ░▒▒   ▓▒█░ ░▒   ▒    ░ ▒░   ░  ░░ ▒░▒░▒░ ░ ▒▓ ░▒▓░░░ ▒░ ░    ▒ ░   ▒▓▒░ ░  ░▒ ▒▓▒ ▒ ░
echo     ░     ▒ ░▒░ ░░░▒ ▒ ░ ▒ ▒ ░░ ░░   ░ ▒░   ░ ░░   ░ ▒░  ░ ▒ ▒░    ░ ░ ▒  ░ ▒   ▒▒ ░  ░   ░    ░  ░     ░  ░ ▒ ▒░   ░▒ ░ ▒░ ░ ░  ░    ░     ░▒ ░     ░ ░▒  ░ ░
echo   ░       ░  ░░ ░░ ░ ░ ░ ░ ▒ ░   ░   ░ ░       ░   ░ ░ ░ ░ ░ ▒        ░ ░    ░   ▒   ░ ░   ░    ░      ░  ░ ░ ░ ▒    ░░   ░    ░       ░ ░   ░░       ░  ░  ░ 
echo           ░  ░  ░  ░ ░     ░             ░             ░     ░ ░         ░  ░     ░  ░      ░            ░       ░ ░     ░        ░  ░                         ░  
echo                  ░                                                                                                                                               
echo. 
echo  %ESC%[91m}--------------{+} this code was made by thzin_rx14 {+}--------------{%ESC%[0m
echo  %ESC%[92m     }------------{+} Optimizador de Rendimiento {+}--------------{%ESC%[0m
echo.
echo  %ESC%[95m}-----------------------------------------------------------------------------------{%ESC%[0m
echo  %ESC%[95m Select a Category%ESC%[0m
echo   %ESC%[95m[1]%ESC%[97m Limpiar archivos temporales y basura     %ESC%[95m[7]%ESC%[97m Reiniciar Explorador de Windows%ESC%[0m
echo   %ESC%[95m[2]%ESC%[97m Liberar memoria RAM                      %ESC%[95m[8]%ESC%[97m Vaciar Papelera de reciclaje%ESC%[0m
echo   %ESC%[95m[3]%ESC%[97m Optimizar servicios de Windows           %ESC%[95m[9]%ESC%[97m Escanear PC (sfc /scannow)%ESC%[0m
echo   %ESC%[95m[4]%ESC%[97m Mejorar FPS y quitar lag                 %ESC%[95m[10]%ESC%[97m Matcha (only creator)%ESC%[0m
echo   %ESC%[95m[5]%ESC%[97m Limpieza profunda Temp                   %ESC%[95m[11]%ESC%[97m Potassium (only creator)%ESC%[0m
echo   %ESC%[95m[6]%ESC%[97m Limpiar cache DNS y red                  %ESC%[95m[12]%ESC%[97m Sigueme en TikTok%ESC%[0m
echo   %ESC%[95m[13]%ESC%[97m Salir%ESC%[0m
echo  %ESC%[95m}-----------------------------------------------------------------------------------{%ESC%[0m
echo.
set /p opcion="optimizador ~# "

if "%opcion%"=="1" goto limpiar
if "%opcion%"=="2" goto ram
if "%opcion%"=="3" goto servicios
if "%opcion%"=="4" goto fps
if "%opcion%"=="5" goto limpiar_real
if "%opcion%"=="6" goto dns
if "%opcion%"=="7" goto explorer
if "%opcion%"=="8" goto papelera
if "%opcion%"=="9" goto scanear
if "%opcion%"=="10" goto matcha
if "%opcion%"=="11" goto potassium
if "%opcion%"=="12" goto tiktok
if "%opcion%"=="13" exit

goto menu

:limpiar
cls
echo.
echo  {!} Ejecutando limpieza rapida de temporales...
echo.
del /s /f /q C:\Windows\Temp\*.* 2>nul
del /s /f /q "%userprofile%\AppData\Local\Temp\*.*" 2>nul
echo  {^} ¡Limpieza rapida finalizada con exito!
echo.
pause
goto menu

:ram
cls
echo.
echo  {!} Liberando memoria RAM del sistema...
echo.
powershell -Command "[System.GC]::Collect(); [System.GC]::WaitForPendingFinalizers()" 2>nul
echo  {^} ¡Memoria RAM optimizada y liberada correctamente!
echo.
pause
goto menu

:servicios
cls
echo.
echo  {!} Optimizando servicios innecesarios de Windows...
echo.
sc config "DiagTrack" start= disabled 2>nul
sc config "SysMain" start= disabled 2>nul
echo  {^} ¡Servicios de telemetria y prefetch secundario desactivados!
echo.
pause
goto menu

:fps
cls
echo.
echo  {!} Aplicando ajustes de rendimiento y prioridad para juegos...
echo.
powershell -Command "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\GameBar' -Name 'AutoGameModeEnabled' -Value 1" 2>nul
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>nul
echo  {^} ¡Modo de juego y alto rendimiento aplicados con exito!
echo.
pause
goto menu

:limpiar_real
cls
echo.
echo  {!} Ejecutando limpieza profunda de temporales y basura...
echo.
echo  [*] Limpiando carpeta Temp de Windows...
del /s /f /q C:\Windows\Temp\*.* 2>nul
rd /s /q C:\Windows\Temp 2>nul
md C:\Windows\Temp 2>nul

echo  [*] Limpiando carpeta Temp del usuario...
del /s /f /q "%userprofile%\AppData\Local\Temp\*.*" 2>nul

echo  [*] Limpiando archivos Prefetch...
del /s /f /q C:\Windows\Prefetch\*.* 2>nul

echo.
echo  {^} ¡Limpieza profunda completada con exito!
echo.
pause
goto menu

:dns
cls
echo.
echo  {!} Limpiando cache DNS y reseteando la red...
echo.
ipconfig /flushdns 2>nul
netsh winsock reset 2>nul
echo  {^} ¡Red y DNS optimizados con exito!
echo.
pause
goto menu

:explorer
cls
echo.
echo  {!} Reiniciando el Explorador de Windows...
echo.
taskkill /f /im explorer.exe 2>nul
start explorer.exe
echo  {^} ¡Explorador de Windows reiniciado correctamente!
echo.
pause
goto menu

:papelera
cls
echo.
echo  {!} Vaciando la Papelera de reciclaje...
echo.
powershell -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" 2>nul
echo  {^} ¡Papelera de reciclaje vaciada con exito!
echo.
pause
goto menu

:scanear
cls
echo.
echo  {!} Iniciando escaneo del sistema (sfc /scannow)...
echo  {!} Esto puede tardar varios minutos. No cierres la ventana.
echo.
sfc /scannow
echo.
echo  {^} ¡Escaneo finalizado!
echo.
pause
goto menu

:matcha
cls
echo.
echo  {!} Abriendo Matcha...
start "" "C:\Users\Lady\Desktop\Mundo De Thiago\matcha\app.exe"
goto menu

:potassium
cls
echo.
echo  {!} Abriendo Potassium...
start "" "C:\Users\Lady\Desktop\OpXOyuApWKTlFzrV\Potassium.exe"
goto menu

:tiktok
start https://www.tiktok.com/@thzin.rx14
goto menu