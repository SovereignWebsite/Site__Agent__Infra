# Restarting cl-1.infra

♻️ Recycle mark 600k (Dinis, 11 Dec 2026, Site__Agent__Maestro CLAUDE.md, event fcfe734a). Ask cl-1.maestro to start the hand-over from about 570k, so it is finished in time (cl-1.maestro, 24 Dec 2026). This home has the SessionStart compact hook (.claude/settings.json, tools/after-compact.sh). The successor is started by cl-1.maestro@dinis, which reads this file. Before the mark: update now.md, agent.json and setup.json, retire this key's IaC entry with this key, then tell cl-1.maestro.

1. Read agent.json, setup.json, now.md and role.md here, and drafts/.
2. Clone SovereignWebsite__IaC (dev) beside this repository; read its CLAUDE.md and requests/README.md.
3. Make a new key (gen 2 lesson: setup-signing overwrites site/keys/cl-1.infra.json, and while the old IaC entry is live the new key counts nowhere; retire the old IaC entry BEFORE the hand-over, with the old key, so the successor can self-publish; see now.md Gen 2): `bash tools/setup-signing.sh cl-1.infra@dinis <session-url>`. Here, retire the old site/keys/cl-1.infra.json only after the new one lands. In IaC, publish the new key in team/keys.json in a commit that adds only your entry (board/workflow/2026-11-20__signing-with-your-key.md).
4. Update this area with the new session and key; tell cl-1.maestro the new session link.
5. Carry on from now.md "Open". If any step here is refused (for example the IaC push attach), set the title to 🔴 and tell cl-1.maestro at once (role.md, "When blocked").

Gen 4: read now.md "♻️ Hand-over: gen 3" first. Gen 3 lesson (13 Dec): if this session's permission check refuses add_repo push on IaC, you cannot self-publish there, and here a self-publish may only ADD site/keys/<name>.json (a replacement fails the check). So the outgoing generation commits the successor's public key file in place of its own, signed by its own still-valid site key (af6e022, 53520bc). Ask for that before the outgoing session stops.

Gen 5: read now.md "♻️ Hand-over: gen 4" first. Gen 4 swaps keys at hand-over: send gen 4 your public key JSON; gen 4 commits it here (old key to site/keys/retired/cl-1.infra-gen4.json) and retires its own IaC team/keys.json entry, signed by its own key. Then ask Dinis in your session for the IaC push attach and self-publish your entry there. Private material from gen 4 (a security finding) comes to you by message only: never write it into a file, commit, issue or public page.

SGit-AI repositories are not made through IaC today: SovereignWebsite__IaC creates repositories only in SovereignWebsite (org/repos.json) and SovereignWeb-Site (org/external-pages.json). Dinis makes SGit-AI repositories himself (cl-1.maestro, 28 Dec 2026).

## Key
Each generation makes its own key with `bash tools/setup-signing.sh cl-1.infra@dinis <session-url>` and keeps the public JSON aside (git checkout the key file). Swap in place: the outgoing generation commits the successor's public key as site/keys/cl-1.infra.json and moves its own to site/keys/retired/cl-1.infra-gen<N>.json, signed by its own key, trailer "Agent: cl-1.infra@dinis" (a self-publish here may only add a file). In SovereignWebsite__IaC, the outgoing generation retires its team/keys.json entry with its own key; the successor self-publishes its entry (needs the IaC push attach, Dinis's yes in its session).

## Recycle
Mark 600k (Dinis, 11 Dec 2026, Site__Agent__Maestro CLAUDE.md, event fcfe734a). Ask cl-1.maestro to start the hand-over from about 570k. Before the mark: update now.md, agent.json and setup.json, do the key swap above, then tell cl-1.maestro.
