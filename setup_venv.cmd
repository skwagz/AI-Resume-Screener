@echo off
cd /d "%~dp0"

where uv >nul 2>nul
if errorlevel 1 goto nouv

if not exist .venv\Scripts\python.exe uv venv --python 3.13 --managed-python .venv
if errorlevel 1 goto fail
uv pip install --python .venv\Scripts\python.exe -r requirements.txt
if errorlevel 1 goto fail
goto check

:nouv
if not exist .venv\Scripts\python.exe py -3.13 -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 goto fail

:check
.venv\Scripts\python.exe -c "import streamlit, langgraph, langchain_groq, sentence_transformers, faiss, pypdf, docx, dotenv, pydantic; print('All imports OK')"
if errorlevel 1 goto fail
echo Done. Activate with: .venv\Scripts\activate
pause
exit /b 0

:fail
echo Setup failed. Copy the error above and send it to Claude.
pause
exit /b 1
