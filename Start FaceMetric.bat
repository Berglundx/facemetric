@echo off
rem Serves this folder on localhost and opens FaceMetric in your default browser.
rem Close this window to stop the app.
cd /d "%~dp0"
start "" "http://localhost:5179/"
python serve.py 5179
if errorlevel 1 (
  echo.
  echo Could not start the local server. Python is required: https://www.python.org/downloads/
  pause
)
