---
name: advise-naming-and-sefr-delivery
description: "ADVISE 3.0" is a marketing name (eTEA = 3rd LCA platform iteration; 4.0/5.0 planned); SEFR is served to netzerohub.sg via eTEA's PACT v3 API; SG-EFR site is dead
metadata:
  type: project
---

Confirmed by the user 2026-12-16:
- **ADVISE 3.0** is a marketing label for the suite eTEA + Green Compass + Identity Portal. The "3.0" exists because eTEA is the third iteration of the team's LCA platform (LCA v2 was the previous one). ADVISE 4.0 and 5.0 are being planned.
- **SEFR** (Singapore Emission Factors Registry): the official public site is https://netzerohub.sg/, which gets its data from eTEA's **PACT v3 API** (`pact_api`, OAuth scope `pact-api/sefr`). SEFR is also an eTEA library ("SEFR Services EF") shared to licensed orgs.
- The old **SG-EFR website** (`sg-efr-frontend`) is no longer in use — don't mention it in user-facing material.

**Why:** the repos/vault don't state any of this (the "ADVISE 3.0" label appears nowhere; vault notes still reference SG-EFR stacks).
**How to apply:** in decks/docs, frame 3.0 as the current generation with 4.0/5.0 ahead; show SEFR's public delivery as PACT v3 API → netzerohub.sg; omit SG-EFR. Onboarding deck: `Documents\ADVISE_3.0_Platform_Overview.pptx` (built by `Documents\ADVISE_eTEA_deck\build_onboarding.py`).
