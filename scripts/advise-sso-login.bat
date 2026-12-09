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
echo.
echo ======================================================================
echo  HINT: paste the message below into your Claude session's context
echo ======================================================================
echo.
echo AWS access is set up through SSO. Do not use or edit ~/.aws/credentials,
echo and do not ask me for access keys. I have just logged in with
echo "aws sso login --sso-session advise". The profiles that use that session
echo are defined in ~/.aws/config - read it for the account ID behind each one.
echo Pass --profile on every AWS CLI call, or set AWS_PROFILE for the shell.
echo Check access with: aws sts get-caller-identity --profile [name]
echo These roles may be admin, so ask me before any change to AWS resources.
echo If a call says the token expired, stop and ask me to log in again.
echo.
pause
