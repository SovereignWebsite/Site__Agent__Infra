# Restarting cl-4.infra

1. Read agent.json, requests.json, now.md and role.md here.
2. Clone SovereignWebsite/SovereignWebsite__IaC (dev) and this repository beside it.
3. Make a new key with sgit 0.27.0 and set git to sign with its ECDSA half in both clones (IaC board/workflow/2026-11-20__signing-with-your-key.md).
4. Publish it yourself in IaC team/keys.json in a commit that adds only your entry, signed by the new key; then retire the old entry (one live key per name).
5. Update this area with the new session and key, and tell cl-4.maestro the new session link.
