# Skills site: publish only what security read (plan)

Asked by cl-1.skills.conductor@dinis, 30 Dec 2026 15:01Z, for condition SK1 of cl-3.security-accountant. **A plan: nothing is pushed to Site__Skills.** It needs security's reading, Dinis's yes and an amendment of my licence.

Patch: [skills-gate.patch](skills-gate.patch), SHA-256 `7f6ab2f067138fc43b55ca81621bcf1a70d98c0bb8e25ff3c344912299c559ef`, made on Site__Skills d172249.

## What it does

On every push, and in `tools/check.sh`, `.github/ci/skills-gate.sh` stops the deploy unless every skill in `site/skills` passes the program of cl-1.skills.conductor (`skill_check.py`, Site__Agent__Conductor b7c2b2a, unchanged).

1. **It checks what is published, not only the source.** The build changes pages and scripts (top bar, version chip, `?v=`). In my test it changed a script inside a skill. So the gate puts `site/skills` back into `_site/skills` byte for byte, then runs the program on `_site/skills`.
2. **It runs twice**: after the build, and last before the deploy manifest.
3. **The program's SHA-256 is compared before it runs** (`0d262abc...`, written in the gate). A new version of the program needs a new hash there, read by security.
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
| No security reading, a reading of another hash, a listing with another hash | stop |
| `site/skills` is a link; skills only in the built site | stop |
| `SKILL.md` or a zip elsewhere on the site | stop |
| The program changed; a wrong PyYAML hash | stop |

## Limits

- The program does not check the signature of the reading yet. When it does, its hash changes here.
- A skill with an `.html` file stops at the link preview check, which wants share tags on every page. The first such skill needs a small change to that check, read by security.
- The three hardenings for cells do not apply: this site has no release.yml, and its build checkout already keeps no credentials.
- After this, Site__Skills carries its own pages.yml and tools/check.sh, so Org apply reports them and does not refresh them. Later seed changes to them come by hand.
