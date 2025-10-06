@echo off
chcp 65001 >nul
title Manutencao Completa - GenSource TI
color 0E

:menu
cls
echo ===========================================
echo       Manutencao Completa do Windows
echo ===========================================
echo.
echo  1 - Atualizar Windows (forcar update)
echo  2 - Limpeza completa (Temp, Windows\Temp, Prefetch)
echo  3 - Limpeza de disco (CleanMgr)
echo  4 - Verificar e reparar disco (CHKDSK)
echo  5 - Verificar e reparar sistema (SFC)
echo  6 - Ferramenta de drivers (Snappy, se existir)
echo  0 - Sair
echo.
set /p op=Escolha uma opcao: 

if "%op%"=="1" goto update
if "%op%"=="2" goto limpeza
if "%op%"=="3" goto cleanmgr
if "%op%"=="4" goto chkdsk
if "%op%"=="5" goto sfc
if "%op%"=="6" goto drivers
if "%op%"=="0" exit
goto menu

:update
echo Forcando verificacao e instalacao de atualizacoes...
wuauclt /detectnow
wuauclt /updatenow
echo Processo iniciado! Pode demorar alguns minutos.
pause
goto menu

:limpeza
echo Limpando arquivos temporarios...
del /s /q /f %temp%\*
del /s /q /f C:\Windows\Temp\*
del /s /q /f C:\Windows\Prefetch\*
echo Limpeza concluida!
pause
goto menu

:cleanmgr
echo Abrindo limpeza de disco...
cleanmgr /sagerun:1
echo (Se ainda nao configurou, execute "cleanmgr /sageset:1" manualmente)
pause
goto menu

:chkdsk
echo Verificando disco C: (pode pedir para reiniciar)...
chkdsk C: /f /r
pause
goto menu

:sfc
echo Verificando e reparando integridade dos arquivos do sistema...
sfc /scannow
pause
goto menu

:drivers
echo Abrindo Snappy Driver Installer (se estiver instalado)...
if exist "C:\Snappy\SDI.exe" (
    start "" "C:\Snappy\SDI.exe"
) else (
    echo Snappy Driver Installer nao encontrado.
    echo Baixe em: https://sdi-tool.org/download/
    start https://sdi-tool.org/download/
)
pause
goto menu