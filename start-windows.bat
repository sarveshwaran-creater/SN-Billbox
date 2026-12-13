@echo off
cd /d "%~dp0"
start "" http://localhost:8000
py server.py || python server.py
pause
