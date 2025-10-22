@echo off
color 02
echo ======================
echo     hello %USERNAME%
echo ======================
title Tool
echo     What would you like to do?
echo.
echo A) create txt anywhere
echo B) Show Date and Time
echo C) Exit
echo D) ask for admin
echo E) run any program
echo F) error message
echo G) delete anything
echo.

set /p choice=Enter your choice (A/B/C/D/E/F): 

if /i "%choice%"=="A" goto hello
if /i "%choice%"=="B" goto time
if /i "%choice%"=="C" goto exit
if /i "%choice%"=="D" goto admin
if /i "%choice%"=="E" goto run
if /i "%choice%"=="F" goto error
if /i "%choice%"=="G" goto del
echo Invalid choice! Try again.
timeout /t 2 >nul
cls
goto :start

:hello
cls
set /p dir=enter the folder path where you want the txt

if not exist "%dir%" (
echo.
echo no such dir
echo creating "%dir%"...
mkdir "%dir%"
)

echo.
set /p filename=enter name of txt(Dont put .txt)

echo.
set /p content=enter what you want inside the txt

echo.
echo creating "%filename%.txt" in "%dir%"
echo %content%>"%dir%\%filename%.txt"

echo.
echo Done!
pause
goto :start

:time
cls
echo The current date and time is:
echo %date% %time%
pause
goto :start

:exit
cls
echo Goodbye, %USERNAME%!
timeout /t 2 >nul
exit

:admin
cls
@echo off
:: Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    :: Relaunch the batch as admin
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
)

:: If we reach here, we have admin rights
echo this now has admin %USERNAME%
pause
goto start

:run
cls
set /p program=type in directory of program you would like to run:
start %program%
goto start

:error
cls
set /p yes=type in message here:
set /p no=type in title here
echo x=MsgBox("%yes%",vbCritical+vbOKOnly,"%no%") > %temp%\error.vbs
wscript //nologo %temp%\error.vbs
del %temp%\error.vbs
goto start

:del
cls
set /p warning=THIS IS UNTESTED AND COULD BE DANGEROUS! do you still want to do this (Y/N)
if /i "%warning%"==N goto delete

:delete
set /p uiop=what is the directory to your file:
DEL /Q "%uiop%"
pause
goto start