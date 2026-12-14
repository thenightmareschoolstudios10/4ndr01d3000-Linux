@echo off
setlocal EnableExtensions EnableDelayedExpansion
set "RAIZ=%~dp0"
set "MEM=%RAIZ%MEMORIA\P41NT"

echo 4ndr01d3000 v1.0 - escreve "ajuda" para ver os comandos.
echo.

:loop
set "in=" & set "c=" & set "args="
set /p "in=4ndr01d3000> "
for /f "tokens=1* delims= " %%a in ("!in!") do set "c=%%a" & set "args=%%b"
if "!c!"=="" goto :loop
if /i "!c!"=="ajuda"      goto :ajuda
if /i "!c!"=="ficheiros"  goto :ficheiros
if /i "!c!"=="ver"        goto :ver
if /i "!c!"=="apagar"     goto :apagar
if /i "!c!"=="memoria"    goto :memoria
if /i "!c!"=="p41nt"      goto :p41nt
if /i "!c!"=="ia"         goto :ia
if /i "!c!"=="data"       goto :data
if /i "!c!"=="limpar"     goto :limpar
if /i "!c!"=="reiniciar"  exit /b 2
if /i "!c!"=="sair"       exit /b 0
echo Comando desconhecido: !c!   ^(escreve "ajuda"^)
goto :loop

:ajuda
echo.
echo  ajuda          - mostra esta lista
echo  p41nt          - abre a app de pintura
echo  ia             - fala com o assistente Andy
echo  ficheiros      - lista os ficheiros guardados na memoria
echo  ver NOME       - mostra um desenho guardado
echo  apagar NOME    - apaga um desenho
echo  memoria        - estado da memoria
echo  data           - data e hora
echo  limpar         - limpa o ecra
echo  reiniciar      - reinicia o sistema
echo  sair           - desliga o sistema
echo.
goto :loop

:ficheiros
echo.
dir /b "!MEM!" 2>nul
echo.
goto :loop

:ver
if "!args!"=="" echo Uso: ver NOME & goto :loop
if not exist "!MEM!\!args!.p41" echo Ficheiro nao encontrado. & goto :loop
echo.
type "!MEM!\!args!.p41"
echo.
goto :loop

:apagar
if "!args!"=="" echo Uso: apagar NOME & goto :loop
if not exist "!MEM!\!args!.p41" echo Ficheiro nao encontrado. & goto :loop
set "ok="
set /p "ok=Apagar !args!? (s/n) "
if /i "!ok!"=="s" del "!MEM!\!args!.p41" & echo Apagado.
goto :loop

:memoria
echo.
echo  Memoria: !MEM!
dir /-c "!MEM!" | findstr /i "ficheiro"
echo.
goto :loop

:p41nt
call "!RAIZ!P41NT.cmd"
cls
goto :loop

:ia
call "!RAIZ!AI.cmd"
goto :loop

:data
echo %date% %time:~0,8%
goto :loop

:limpar
cls
goto :loop
