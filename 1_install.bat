@echo off
REM ---------------------------------------------------------------
REM  STEP 1 - Run this ONCE. It installs the Python libraries the
REM  project needs (Streamlit, pandas, NumPy, Matplotlib, scikit-learn).
REM ---------------------------------------------------------------
cd /d "%~dp0"
echo Installing the required Python libraries... (this can take a few minutes)
echo.
python -m pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo Installation FAILED.
    echo  - Make sure Python is installed and "Add Python to PATH" was ticked, OR
    echo  - open "Anaconda Prompt", go to this folder with  cd  and run:
    echo        pip install -r requirements.txt
) else (
    echo.
    echo Done! Now double-click  2_run_app.bat  to start the application.
)
echo.
pause
