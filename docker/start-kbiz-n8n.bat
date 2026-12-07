@echo off
chcp 65001 >nul
echo ============================================================
echo   K-Biz n8n AI Automation Kit — 1-Click Docker Launcher
echo ============================================================
if not exist ".env" (
  copy ".env.example" ".env" >nul
  echo [안내] .env 파일이 자동 생성되었습니다.
  echo        .env 파일에 API 키를 입력한 뒤 이 스크립트를 다시 실행하세요.
  notepad ".env"
  exit /b 0
)
docker compose up -d
if %ERRORLEVEL% NEQ 0 (
  echo [오류] Docker Desktop이 실행 중인지 확인해주세요.
  pause
  exit /b 1
)
echo.
echo [완료] n8n이 실행되었습니다: http://localhost:5678
start http://localhost:5678
pause
