Render node package (prepared 2026-11-30, NOT yet deployed - Render account not created, GitHub OAuth blocked in cloud browser).
Deploy once account exists: push this dir to a repo under firstmuse-ai, Render New > Web Service > Docker, region Singapore, plan Free, port comes from config (10000) - set PORT mapping via service env if Render requires $PORT: if so change config port via gen step.
Verify after deploy: from Singapore VPS, xray client dial generate_204 x3 + check exit IP/ASN.
Limits: free 750h/mo, spin down after 15min idle (~1min wake), high outbound volume may be suspended per Render free docs - low-traffic personal use only.
