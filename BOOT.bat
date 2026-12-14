@echo off
setlocal EnableExtensions
title 4ndr01d3000
color 0A
cd /d "%~dp0"

:boot
if not exist "MEMORIA\P41NT" mkdir "MEMORIA\P41NT"
cls
echo.
echo   ############################################
echo   #                                          #
echo   #            4 n d r 0 1 d 3 0 0 0         #
echo   #                 v1.0                     #
echo   #                                          #
echo   ############################################
echo.
echo   [ OK ] A verificar memoria...
ping -n 2 127.0.0.1 >nul
echo   [ OK ] A montar MEMORIA\P41NT...
ping -n 2 127.0.0.1 >nul
echo   [ OK ] A iniciar kernel...
ping -n 2 127.0.0.1 >nul
cls
call KERNEL.cmd
if errorlevel 2 goto :boot

cls
echo.
echo   4ndr01d3000 desligado. Ate breve!
ping -n 2 127.0.0.1 >nul
exit /b 0
