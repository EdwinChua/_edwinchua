---
name: aws-sso-advise-profiles
description: "All 7 ADVISE AWS accounts are reachable via one SSO session `advise` (profiles etea, green-compass, identity-portal, ecmas-demo, industrial-symbiosis, lca-platform, sis-admin); never store pasted keys"
metadata:
  node_type: memory
  type: reference
  originSessionId: cbb94575-dc97-4ac1-b931-168e6565501d
  modified: 2026-12-09T09:10:45.992Z
---

Set up 2026-12-09 in `~/.aws/config` (backup `config.bak-20261209-170555`):
- `[sso-session advise]` start URL `https://d-966765f882.awsapps.com/start`, region ap-southeast-1.
- Profiles (all role AdministratorAccess, verified): `etea` 149536453305, `green-compass` 877228541743, `identity-portal` 701518539545, `ecmas-demo` 060795941229, `industrial-symbiosis` 845801992567, `lca-platform` 804210690368, `sis-admin` 622168575424 (likely the org management account).
- Daily login: Desktop shortcut "ADVISE AWS Login" → `~/.aws/advise-sso-login.bat` (`aws sso login --sso-session advise`, then checks all 7).
- Older profile names (sis-susadmin, advise-leaf, *_AdministratorAccess, AdministratorAccess-<id>) still exist but prefer these.

**Why:** the user used to paste temporary keys; I must not write real AWS keys/tokens to files on their behalf, so SSO profiles are the working path.
**How to apply:** at the start of AWS work, run `cmd //c "%USERPROFILE%\.aws\advise-sso-login.bat /nopause"` in the BACKGROUND (skips login if still valid; otherwise opens the user's browser — ask them to approve) and read its output; then use `--profile <name>`. Verified working 2026-12-10. All profiles are admin — treat every call as able to change prod. No read-only role exists yet.
