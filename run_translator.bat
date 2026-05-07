@echo off
cd /d "%~dp0"

echo Starting HelixFrame Translator...

python -m pip show gradio >nul 2>&1
if errorlevel 1 (
    echo Installing required packages...
    python -m pip install -r requirements.txt
) else (
    echo Requirements already available. Skipping reinstall.
)

echo Launching app...
python app.py

pause