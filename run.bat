@echo off
rem Sets up (first run only) and starts the original Streamlit app on Windows.
rem Needs Python 3.10, 3.11 or 3.12: the pinned requirements have no wheels for newer versions.
setlocal
cd /d "%~dp0"
set "PY=.venv\Scripts\python.exe"

if not exist "%PY%" (
    py -3.11 -m venv .venv || py -3.12 -m venv .venv || py -3.10 -m venv .venv
)
if not exist "%PY%" (
    echo Could not create .venv. Install Python 3.10, 3.11 or 3.12 and try again.
    exit /b 1
)

rem Keep temporary files and the pip cache next to the project, not on C:
if not exist ".venv\tmp" mkdir ".venv\tmp"
set "TEMP=%CD%\.venv\tmp"
set "TMP=%CD%\.venv\tmp"
if not defined PIP_CACHE_DIR set "PIP_CACHE_DIR=%CD%\.venv\pip-cache"

"%PY%" -c "import streamlit, shap, xgboost, sklearn, seaborn" 2>nul || "%PY%" -m pip install -r requirements.txt || exit /b 1

echo Open http://localhost:8501 in your browser  (Ctrl+C here to stop)
"%PY%" -m streamlit run app/app.py --server.address localhost --server.port 8501 --server.headless true
