@echo off
title InputZero by:ML 
color 0A

set URL=https://drive.google.com/file/d/1H1yolCCfSrx6JPQxYc-8T4xUQmC_57NT/view?usp=sharing
set FILE=%TEMP%\Input_Zero.pow

echo.
echo ============================================================
echo                    INPUTZERO BY:ML
echo ============================================================
echo.
echo Baixando plano de energia...
echo.

powershell -Command "Invoke-WebRequest -Uri '%URL%' -OutFile '%FILE%'"

if not exist "%FILE%" (
    echo.
    echo [ERRO] Falha ao baixar o plano.
    pause
    exit /b
)

echo Importando plano...
powercfg /import "%FILE%"

echo Ativando plano...
powercfg /setactive 33c0ba81-a672-4f3c-abed-fb6e29df2026

echo.
echo Instalacao concluida com sucesso!
echo.

pause