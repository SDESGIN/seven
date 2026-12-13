@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
 echo Instale Node.js 20 ou superior antes de iniciar.
 pause
 exit /b 1
)
if not exist .env (
 copy .env.example .env >nul
 echo Configure seu usuario e uma senha unica no arquivo .env. Salve e feche.
 start /wait notepad .env
)
start "Seven Server" /min node server.mjs
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:3000
