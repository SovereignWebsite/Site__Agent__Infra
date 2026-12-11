# Restarting cl-1.infra

♻️ Hand-over at 600k tokens, not before (Dinis Cruz, 11 Dec 2026 10:44 UTC, Site__Agent__Maestro CLAUDE.md "Recycle at 600k"; supersedes 380k and 250k/300k). This home has the SessionStart compact hook (.claude/settings.json, tools/after-compact.sh). The successor is started by cl-1.maestro@dinis, which reads this file. Before the mark: update now.md, agent.json and setup.json, retire this key's IaC entry with this key, then tell cl-1.maestro.

1. Read agent.json, setup.json, now.md and role.md here, and drafts/.
2. Clone SovereignWebsite__IaC (dev) beside this repository; read its CLAUDE.md and requests/README.md.
3. Make a new key (gen 2 lesson: setup-signing overwrites site/keys/cl-1.infra.json, and while the old IaC entry is live the new key counts nowhere; retire the old IaC entry BEFORE the hand-over, with the old key, so the successor can self-publish; see now.md Gen 2): `bash tools/setup-signing.sh cl-1.infra@dinis <session-url>`. Here, retire the old site/keys/cl-1.infra.json only after the new one lands. In IaC, publish the new key in team/keys.json in a commit that adds only your entry (board/workflow/2026-11-20__signing-with-your-key.md).
4. Update this area with the new session and key; tell cl-1.maestro the new session link.
5. Carry on from now.md "Open".
