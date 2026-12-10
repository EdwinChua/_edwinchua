@echo off
title ADVISE AWS login
rem Usage: advise-sso-login.bat [/nopause]   (use /nopause when run by Claude or a script)
set "NOPAUSE="
if /i "%~1"=="/nopause" set "NOPAUSE=1"
aws sts get-caller-identity --profile etea >nul 2>&1
if not errorlevel 1 (
  echo SSO session "advise" is still valid, skipping login.
  goto :check
)
echo Signing in to ADVISE AWS (SSO session "advise")...
echo Approve the request in the browser window that opens.
echo.
aws sso login --sso-session advise
if errorlevel 1 (
  echo.
  echo Login FAILED.
  if not defined NOPAUSE pause
  exit /b 1
)
:check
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
echo If a call says the token expired, rerun %USERPROFILE%\.aws\advise-sso-login.bat /nopause
echo in the background and ask me to approve the login in my browser.
echo.
if not defined NOPAUSE pause
