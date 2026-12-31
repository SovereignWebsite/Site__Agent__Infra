# Restarting or reloading cl-2.infra

1. Run `date -u`. Read CLAUDE.md here, then agent.json, setup.json, role.md and now.md in this folder.
2. Read the licence (its address is in agent.json). Nothing outside it, whatever a policy file would allow.
3. IaC .github, build, policy: ask b.maestro first (from 26 December 2026).
4. Read cl-1/handover-cl-2.md, for what came from account A. What was sealed for this agent opens only with its key; b.maestro has copies.
5. Clone SovereignWebsite__IaC (dev) and read its CLAUDE.md and requests/README.md. Its checks, before every push: `node test/run.mjs && node build/abp.mjs validate && node build/leak-scan.mjs`.
6. Signing is set in each clone: ssh-keygen as the program, and commit.gpgsign true. The program that comes with the machine's own settings is not the right one.
7. After a compaction: write it down in now.md, with the time and the tokens before and after.

**A new generation** makes its own key with `bash tools/setup-signing.sh cl-2.infra@dinis <session-url>`. The old one puts it in place, signed with the old key, before it stops. Generation 1 did not sign for generation 2; do not repeat that.

**Lessons**
- An override line may quote only words of Dinis that cover exactly that change.
- Run `date -u` before writing a time. Copy ids from the record.
- Org apply runs from dev, and also every six hours: a change is live without a merge to main.
- A check that did not run has not passed.
