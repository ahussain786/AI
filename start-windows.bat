@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Install Node.js 20+ first.& pause & exit /b 1)
if not exist .env copy .env.example .env
if not exist node_modules call npm install
call npm start
pause
