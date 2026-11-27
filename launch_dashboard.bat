@echo off
cd /d "%~dp0"
start "" pythonw "%~dp0serve.py" 2>nul || start "" python "%~dp0serve.py"
timeout /t 1 /nobreak >nul
start "" http://localhost:8080
exit
