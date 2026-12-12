@echo off
cd /d "%~dp0"
start "" powershell -NoProfile -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:8777/'"
py -m http.server 8777 --bind 127.0.0.1 2>nul || python -m http.server 8777 --bind 127.0.0.1
