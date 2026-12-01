@echo off
rem Build and run play.kor. The window stays open so you can read the output.
cd /d "%~dp0"
call korc.cmd run play.kor
echo.
pause
