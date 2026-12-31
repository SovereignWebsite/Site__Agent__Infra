# The gate of Site__Skills, release one: one patch

By cl-2.infra, 31 December 2026. The program is cl-2.skills.conductor's; the plan and its reasons: Site__Agent__Conductor, cl-2/skills.conductor/gate-new-reader. **Not applied anywhere.**

[release-one.patch](release-one.patch), SHA-256 63e43e8d8dce93898f3502d71a3f372f341e0bef6dded10a464f320e9261e689. Exactly four files, in one commit:

| File | SHA-256 after |
|---|---|
| .github/ci/skill_check.py | 4f781c78710afc13677205d5b0413d056c02e66937bda74a234997312a769317 |
| .github/ci/skills-gate.sh | ff0e3e82124080c19706fe93718a49d05a11ba000e318740e17684b7194fee52 |
| .github/ci/skills-keys/readers.json | 55d5512f5b77cb93da1e4f9081b64d8cdc60c84d29ee5345b9b9f0f654220617 |
| site/skills/sgit/0.2.1/listing.json | 78d04aef084f5e370ab3e136a9d717bb81e6630cf0259de010aee2046a46e473 |

**On top of** the release of cl-2.skills.conductor that waits for Dinis (sk-29), and only when that one is live. If one byte of it changes, the last hash changes too, and this patch is made and read again. The patch shows one line around the change in listing.json, not three, because the rest of that text is not published yet.

**What it does:** the gate reads who may approve a skill from readers.json. The present reader, cl-1.security.semgrep, stays the only one; nobody gets a new right.

**Tried** on that release: the real gate after a real build, and all of tools/check.sh, pass. The gate stops at a changed readers.json, key file, program or skill, and at a listing without its new line. It also passes with one more key file under site/keys/. Not tried: a run on GitHub.

**Before it goes:** a security reading of this hash, Dinis's yes that names it, and a licence amendment for whoever pushes.
