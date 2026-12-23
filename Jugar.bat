@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "GAME=%~dp0Build\Prototipo\Windows\SK_DecodeGame.exe"
if /i "%~1"=="recompilar" goto build
if exist "%GAME%" goto play

:build
if not defined UE_ROOT set "UE_ROOT=%USERPROFILE%\Epic Games\UE_5.8"
if not exist "%UE_ROOT%\Engine\Build\BatchFiles\RunUAT.bat" set "UE_ROOT=%ProgramFiles%\Epic Games\UE_5.8"
if not exist "%UE_ROOT%\Engine\Build\BatchFiles\RunUAT.bat" (
    echo No se encuentra Unreal Engine 5.8. Define UE_ROOT con su carpeta de instalacion.
    goto error
)
echo Preparando el juego para Windows. La primera compilacion puede tardar varios minutos.
call "%UE_ROOT%\Engine\Build\BatchFiles\RunUAT.bat" BuildCookRun "-project=%~dp0SK_DecodeGame.uproject" -noP4 -platform=Win64 -clientconfig=Development -build -cook -map=/Game/ThirdPerson/Lvl_ThirdPerson -stage -pak -archive "-archivedirectory=%~dp0Build\Prototipo" -unattended -utf8output -noCodeSign
if errorlevel 1 goto error
if not exist "%GAME%" goto error

:play
start "" /D "%~dp0Build\Prototipo\Windows" "%GAME%" -windowed -ResX=1280 -ResY=720
if errorlevel 1 goto error
exit /b 0

:error
echo No se pudo iniciar SK_DecodeGame. Revisa los mensajes anteriores.
pause
exit /b 1
