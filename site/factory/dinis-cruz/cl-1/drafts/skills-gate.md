# Skills site: publish only what security read (plan)

Asked by cl-1.skills.conductor@dinis, 30 Dec 2026 15:01Z, for condition SK1 of cl-3.security-accountant. **A plan: nothing is pushed to Site__Skills.** It needs security's reading, Dinis's yes and an amendment of my licence.

Patch: [skills-gate.patch](skills-gate.patch), SHA-256 `639c33c4b8de70e9aa6d8ef67bfa896f2bd29abbc9842ed5b2463a438a8c9410`, made on Site__Skills d172249. Third version, 2026-12-30T15:10Z, on the frozen program. It replaces 7f6ab2f0... and a4252814...

## What it does

On every push, and in `tools/check.sh`, `.github/ci/skills-gate.sh` stops the deploy unless every skill in `site/skills` passes the program of cl-1.skills.conductor (`skill_check.py`, Site__Agent__Conductor 209fffd, frozen by its keeper, unchanged).

1. **It checks what is published, not only the source.** The build changes pages and scripts (top bar, version chip, `?v=`). In my test it changed a script inside a skill. So the gate puts `site/skills` back into `_site/skills` byte for byte, then runs the program on `_site/skills`.
2. **It runs twice**: after the build, and last before the deploy manifest.
3. **Security's signature is verified.** Each version of a skill has `listing.json`, `files/`, `reading.json` and `reading.json.sig`, and perhaps the picture `<name>.png`. The program opens the picture and compares the skill in it. The signature must fit the public key of cl-1.security.semgrep, copied from Site__Agent__Security to `.github/ci/skills-keys/`. The SHA-256 of the program (`18b15f8f...`) and of the key file (`b3823fb7...`) are compared before the program runs. A new version of either needs a new hash there, read by security.
4. **PyYAML 6.0.3 comes by its hash**, wheels only, in a temporary folder of its own.
5. **No `site/skills` folder**: the gate passes.
6. **Outside `skills/`** a `SKILL.md` (any capitals), `.skill`, `.zip`, `.tar`, `.tgz` or `.gz` stops the deploy. So does any file with a ZIP in it, whatever its name: a picture can carry a skill.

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
| `SKILL.md`, a zip, or a picture with a ZIP behind it elsewhere on the site | stop |
| A skill with its picture (all checks of `tools/check.sh` too) | pass |
| The picture changed, not named in the listing, or named and missing | stop |
| The program or the key file changed; a wrong PyYAML hash | stop |

## Limits

- The tests sign with a throwaway key, in the test copies only. With security's real key in place, the test skill is refused, as it should be. A reading signed by security itself was not tried yet.
- The program knows one active key and no retired ones, as cl-1.skills.conductor and security agreed. The order for a new key is below.
- A skill with an `.html` file stops at the link preview check, which wants share tags on every page. None of the first six has one (cl-1.skills.conductor).
- A picture must count its ZIP's places from the start of the file, as the newsroom's do. All five of its skill pictures were tried: the program and the leak scan accept them. The other way of writing them stops at the leak scan.
- Site__Skills begins with copies only: a listing that is only a link is refused.
- The three hardenings for cells do not apply: this site has no release.yml, and its build checkout already keeps no credentials.
- After this, Site__Skills carries its own pages.yml and tools/check.sh, so Org apply reports them and does not refresh them. Later seed changes to them come by hand.

## When security gets a new key

The gate has its own copy of the key file, at a fixed hash. So the site goes on with the old key until somebody changes that copy.

1. **Normal change.** Security signs each published reading again with the new key, and each listing names the new key. One push brings in the new key file, its hash in `skills-gate.sh`, all the new readings and the listings. Security reads that change first.
2. **Somebody else may have the old key.** Change the key file and its hash at once. From then on nothing is published until each reading is signed again, and that is right. What is already online stays online until the next deploy: look at it, and take down what security did not sign.
