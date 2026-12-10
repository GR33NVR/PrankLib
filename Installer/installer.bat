@echo off
chcp 65001 >nul
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:Menu
cls
echo PrankLibrary installation helper V1.0.0
echo %ESC%[38;2;255;105;180m╭━━┳━╮╱╭┳━━━┳━━━━┳━━━┳╮╱╱╭╮╱╱╭━━━┳━━━╮╭╮╱╭┳━━━┳╮╱╱╭━━━┳━━━┳━━━╮
echo %ESC%[38;2;235;85;195m╰┫┣┫┃╰╮┃┃╭━╮┃╭╮╭╮┃╭━╮┃┃╱╱┃┃╱╱┃╭━━┫╭━╮┃┃┃╱┃┃╭━━┫┃╱╱┃╭━╮┃╭━━┫╭━╮┃
echo %ESC%[38;2;215;65;210m╱┃┃┃╭╮╰╯┃╰━━╋╯┃┃╰┫┃╱┃┃┃╱╱┃┃╱╱┃╰━━┫╰━╯┃┃╰━╯┃╰━━┫┃╱╱┃╰━╯┃╰━━┫╰━╯┃
echo %ESC%[38;2;195;50;225m╱┃┃┃┃╰╮┃┣━━╮┃╱┃┃╱┃╰━╯┃┃╱╭┫┃╱╭┫╭━━┫╭╮╭╯┃╭━╮┃╭━━┫┃╱╭┫╭━━┫╭━━┫╭╮╭╯
echo %ESC%[38;2;170;35;240m╭┫┣┫┃╱┃┃┃╰━╯┃╱┃┃╱┃╭━╮┃╰━╯┃╰━╯┃╰━━┫┃┃╰╮┃┃╱┃┃╰━━┫╰━╯┃┃╱╱┃╰━━┫┃┃╰╮
echo %ESC%[38;2;145;20;255m╰━━┻╯╱╰━┻━━━╯╱╰╯╱╰╯╱╰┻━━━┻━━━┻━━━┻╯╰━╯╰╯╱╰┻━━━┻━━━┻╯╱╱╰━━━┻╯╰━╯%ESC%[0m
echo Install options are below.
echo [1.] Install dog shutdown prank
echo [2.] Install cat shutdown prank
echo [3.] Install visual camel shutdown prank
echo.

:: Clear the variable first in case the user just presses Enter
set "optionChoice="
set /p "optionChoice=Your Choice: "

:: Check which number was entered
if "%optionChoice%"=="1" goto Option1
if "%optionChoice%"=="2" goto Option2
if "%optionChoice%"=="3" goto Option3

:: Handle invalid choices
echo Invalid choice! Please type 1, 2, or 3.
timeout /t 2 >nul
goto Menu

:Option1
echo Installing dog shutdown prank...
xcopy "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\iconic dog shutdown prank\dog_assets" "%USERPROFILE%\Documents\dog_assets" /E /I /Y
timeout /t 1 /nobreak >nul
copy /Y "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\iconic dog shutdown prank\dog.png.lnk" "%USERPROFILE%\Desktop\dog.png.lnk"
goto End

:Option2
echo Installing cat shutdown prank...
xcopy "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\cat shutdown prank for those who perfer cats\cat_assets" "%USERPROFILE%\Documents\cat_assets" /E /I /Y
timeout /t 1 /nobreak >nul
copy /Y "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\cat shutdown prank for those who perfer cats\cat.png.lnk" "%USERPROFILE%\Desktop\cat.png.lnk"
goto End

:Option3
echo Installing visual camel shutdown prank...
xcopy "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\camel visual prank\camel_assets" "%USERPROFILE%\Documents\camel_assets" /E /I /Y
timeout /t 1 /nobreak >nul
copy /Y "%USERPROFILE%\Desktop\PrankLib\Pranks\Shutdown Restart or Logout Pranks\camel visual prank\camel.png.lnk" "%USERPROFILE%\Desktop\camel.png.lnk"
goto End

:End
echo Installed successfully!
pause
