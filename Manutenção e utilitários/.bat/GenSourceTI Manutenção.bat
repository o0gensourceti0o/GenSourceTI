@echo off
title Ferramentas de Suporte - GenSource TI
color 0A

:menu
cls
echo ===========================================
echo          Ferramentas de Suporte
echo ===========================================
echo.
echo  1 - Limpar arquivos temporarios
echo  2 - Renovar IP e limpar DNS
echo  3 - Resetar configuracoes de rede
echo  4 - Testar conexao com a internet
echo  5 - Abrir AnyDesk (ou baixar se nao tiver)
echo  0 - Sair
echo.
set /p op=Escolha uma opcao: 

if "%op%"=="1" goto limpar
if "%op%"=="2" goto ipdns
if "%op%"=="3" goto resetrede
if "%op%"=="4" goto teste
if "%op%"=="5" goto anydesk
if "%op%"=="0" exit
goto menu

:limpar
echo Limpando arquivos temporarios...
del /s /q /f %temp%\*
rd /s /q %temp%
md %temp%
echo Limpando cache do Windows Update...
net stop wuauserv
del /s /q /f C:\Windows\SoftwareDistribution\Download\*
net start wuauserv
echo Limpeza concluida!
pause
goto menu

:ipdns
echo Renovando IP e limpando cache DNS...
ipconfig /release
ipconfig /renew
ipconfig /flushdns
echo Feito!
pause
goto menu

:resetrede
echo Resetando configuracoes de rede...
netsh winsock reset
netsh int ip reset
ipconfig /flushdns
echo Rede resetada. Reinicie o computador para concluir.
pause
goto menu

:teste
echo Testando conexao com Google (IP)...
ping 8.8.8.8
echo.
echo Testando conexao com Google (DNS)...
ping www.google.com
pause
goto menu

:anydesk
echo Verificando AnyDesk...
if exist "C:\Program Files (x86)\AnyDesk\AnyDesk.exe" (
    start "" "C:\Program Files (x86)\AnyDesk\AnyDesk.exe"
) else (
    if exist "C:\Program Files\AnyDesk\AnyDesk.exe" (
        start "" "C:\Program Files\AnyDesk\AnyDesk.exe"
    ) else (
        echo AnyDesk nao encontrado.
        echo Abrindo site para download...
        start https://anydesk.com/pt/downloads/windows
    )
)
pause
goto menu