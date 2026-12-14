@echo off
setlocal EnableExtensions EnableDelayedExpansion
set "DIR=%~dp0MEMORIA\P41NT"
if not exist "!DIR!" mkdir "!DIR!"
set "brush=#"
call :novo

:redraw
cls
echo ===== P41NT =====   pincel: !brush!
echo.
echo     0123456789012345
for /l %%y in (1,1,8) do echo   %%y !row%%y!
echo.
echo  X Y        pintar na coluna X (0-15), linha Y (1-8)
echo  E X Y      apagar     ^|  B 1-5   escolher pincel (# * @ o +)
echo  NOVO       tela limpa ^|  LISTA   desenhos guardados
echo  GUARDAR N  guardar    ^|  ABRIR N abrir    ^|  SAIR
echo.

:prompt
set "in=" & set "a=" & set "b=" & set "c="
set /p "in=P41NT> "
for /f "tokens=1,2,3" %%i in ("!in!") do set "a=%%i" & set "b=%%j" & set "c=%%k"
if "!a!"=="" goto :prompt
if /i "!a!"=="sair"    exit /b 0
if /i "!a!"=="novo"    call :novo & goto :redraw
if /i "!a!"=="b"       goto :pincel
if /i "!a!"=="e"       goto :apagar
if /i "!a!"=="guardar" goto :guardar
if /i "!a!"=="abrir"   goto :abrir
if /i "!a!"=="lista"   goto :lista
set "x=!a!" & set "y=!b!"
goto :pintar

:pincel
if "!b!"=="1" set "brush=#"
if "!b!"=="2" set "brush=*"
if "!b!"=="3" set "brush=@"
if "!b!"=="4" set "brush=o"
if "!b!"=="5" set "brush=+"
goto :redraw

:apagar
set "tmp=!brush!"
set "brush=."
set "x=!b!" & set "y=!c!"
call :valida
if defined erro set "brush=!tmp!" & goto :erro
call :pix
set "brush=!tmp!"
goto :redraw

:pintar
call :valida
if defined erro goto :erro
call :pix
goto :redraw

:guardar
if "!b!"=="" goto :erro
set "f=!DIR!\!b!.p41"
type nul > "!f!"
for /l %%y in (1,1,8) do >>"!f!" echo(!row%%y!
echo Guardado em memoria: !b!.p41
pause >nul
goto :redraw

:abrir
if "!b!"=="" goto :erro
set "f=!DIR!\!b!.p41"
if not exist "!f!" goto :erro
set "n=0"
for /f "usebackq delims=" %%l in ("!f!") do set /a n+=1 & set "row!n!=%%l"
goto :redraw

:lista
echo.
dir /b "!DIR!"
echo.
pause
goto :redraw

:erro
echo Comando ou valor invalido.
pause >nul
goto :redraw

rem ---------------- sub-rotinas ----------------
:novo
for /l %%y in (1,1,8) do set "row%%y=................"
exit /b

:valida
set "erro="
if "!x!"=="" set "erro=1" & exit /b
if "!y!"=="" set "erro=1" & exit /b
for /f "delims=0123456789" %%z in ("!x!!y!") do set "erro=1"
if defined erro exit /b
:zx
if "!x:~0,1!"=="0" if not "!x!"=="0" set "x=!x:~1!" & goto :zx
:zy
if "!y:~0,1!"=="0" if not "!y!"=="0" set "y=!y:~1!" & goto :zy
if not "!x:~2!"=="" set "erro=1" & exit /b
if not "!y:~1!"=="" set "erro=1" & exit /b
if !x! gtr 15 set "erro=1"
if !y! lss 1  set "erro=1"
if !y! gtr 8  set "erro=1"
exit /b

:pix
set /a xp=x+1
set "r=!row%y%!"
set "row%y%=!r:~0,%x%!%brush%!r:~%xp%!"
exit /b
