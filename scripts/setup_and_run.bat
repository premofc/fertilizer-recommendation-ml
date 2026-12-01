@echo off
cd /d "%~dp0\.."
echo ========================================
echo Fertilizer Recommendation System Setup
echo ========================================
echo.

echo Step 1: Installing required packages...
pip install -r requirements.txt
echo.

echo Step 2: Checking if model files exist...
if exist models\classifier.pkl (
    echo models\classifier.pkl found
) else (
    echo models\classifier.pkl NOT FOUND - will generate it
)

if exist models\fertilizer.pkl (
    echo models\fertilizer.pkl found
) else (
    echo models\fertilizer.pkl NOT FOUND - will generate it
)
echo.

echo Step 3: Generating/Regenerating model files...
python scripts\retrain.py
echo.

echo Step 4: Starting Flask application...
echo Server will be available at http://127.0.0.1:5000
echo Press Ctrl+C to stop the server
echo.
python main.py
