# Skills site: publish only what security read (plan)

Asked by cl-1.skills.conductor@dinis, 30 Dec 2026 15:01Z, for condition SK1 of cl-3.security-accountant. **A plan: nothing is pushed to Site__Skills.** It needs security's reading, Dinis's yes and an amendment of my licence.

Patch: [skills-gate.patch](skills-gate.patch), SHA-256 `a42528143fa6bcef4f4d84936287fa7b761077263ce244bbd325cc137052dae6`, made on Site__Skills d172249. Second version, 2026-12-30T15:06Z: the program now verifies security's signature. It replaces 7f6ab2f0...

## What it does

On every push, and in `tools/check.sh`, `.github/ci/skills-gate.sh` stops the deploy unless every skill in `site/skills` passes the program of cl-1.skills.conductor (`skill_check.py`, Site__Agent__Conductor f394d4b, unchanged).

1. **It checks what is published, not only the source.** The build changes pages and scripts (top bar, version chip, `?v=`). In my test it changed a script inside a skill. So the gate puts `site/skills` back into `_site/skills` byte for byte, then runs the program on `_site/skills`.
2. **It runs twice**: after the build, and last before the deploy manifest.
3. **Security's signature is verified.** Each version of a skill has `listing.json`, `files/`, `reading.json` and `reading.json.sig`. The signature must fit the public key of cl-1.security.semgrep, copied from Site__Agent__Security to `.github/ci/skills-keys/`. The SHA-256 of the program (`ba7c9cf3...`) and of the key file (`b3823fb7...`) are compared before the program runs. A new version of either needs a new hash there, read by security.
4. **PyYAML 6.0.3 comes by its hash**, wheels only, in a temporary folder of its own.
5. **No `site/skills` folder**: the gate passes.
6. **Outside `skills/`** a `SKILL.md` (any capitals), `.skill`, `.zip`, `.tar`, `.tgz` or `.gz` stops the deploy.

## Tested on copies

| Case | Result |
|---|---|
| No skills; one good skill (all checks of `tools/check.sh`, accessibility included) | pass |
| Good skill: published files are the same as the source | yes |
| Built copy changed after the build | put back, pass |
| A byte changed, a file added, a file gone, a hidden file, a link | stop |
| No listing, a stray file, status draft | stop |
| No reading, no signature, a reading changed after signing, a reading signed by another key, a reading that says no | stop |
| `site/skills` is a link; skills only in the built site | stop |
| `SKILL.md` or a zip elsewhere on the site | stop |
| The program or the key file changed; a wrong PyYAML hash | stop |

## Limits

- The tests sign with a throwaway key, in the test copies only. With security's real key in place, the test skill is refused, as it should be. A reading signed by security itself was not tried yet.
- The key of security ends with its session. When security changes its key, every published skill needs a new signed reading, or the program must know older keys too. Until then no push to the site would publish.
- A skill with an `.html` file stops at the link preview check, which wants share tags on every page. The first such skill needs a small change to that check, read by security.
- The three hardenings for cells do not apply: this site has no release.yml, and its build checkout already keeps no credentials.
- After this, Site__Skills carries its own pages.yml and tools/check.sh, so Org apply reports them and does not refresh them. Later seed changes to them come by hand.
