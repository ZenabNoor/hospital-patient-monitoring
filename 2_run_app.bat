@echo off
REM ---------------------------------------------------------------
REM  STEP 2 - Starts the application.
REM  Your web browser opens automatically at http://localhost:8501
REM  Keep this black window open while you use the app.
REM  To stop the app, close this window (or press Ctrl + C).
REM ---------------------------------------------------------------
cd /d "%~dp0"
echo Starting the Hospital Patient Monitoring app...
echo Keep this window open while using the app. Close it to stop the app.
echo.
python -m streamlit run app.py
echo.
echo The app has stopped. If you saw an error above, run 1_install.bat first.
pause
