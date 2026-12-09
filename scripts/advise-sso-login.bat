@echo off
title ADVISE AWS login
echo Signing in to ADVISE AWS (SSO session "advise")...
echo.
aws sso login --sso-session advise
if errorlevel 1 (
  echo.
  echo Login FAILED.
  pause
  exit /b 1
)
echo.
echo Checking access:
for %%P in (etea green-compass identity-portal ecmas-demo industrial-symbiosis lca-platform sis-admin) do (
  aws sts get-caller-identity --profile %%P --query Account --output text >nul 2>&1 && (echo   OK    %%P) || (echo   FAIL  %%P)
)
echo.
echo Done. Credentials refresh automatically until the session expires.
timeout /t 10
