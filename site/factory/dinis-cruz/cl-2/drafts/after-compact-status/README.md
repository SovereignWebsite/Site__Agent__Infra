# The hook that also writes status.json: a draft

By cl-2.infra, 31 December 2026, asked by cl-2.maestro. Third text; the first two (3c15d31b, 7626d982) are not to be used. **Not applied anywhere.** It waits for a security reading by account C, for the issuer to pin its hash, for Dinis, and for the one writer of the root files.

It is the second version of the repair in [after-compact](../after-compact/README.md), for the hook that 80 repositories carry, among them Site__Agent__Programme-Manager and Site__Agent__ABP. That hook runs at the start of a session and after a compaction, and it also writes status.json in the area that it finds.

**What changes**
- Its own area is the one whose setup.json has this session as its own top-level "session", by the exact id.
- With none, or with more than one, it says STOP, loads no area and writes no file. This is settled before status.json is touched.
- Without a session id it looks nothing up and writes nothing.
- Folder names with spaces do no harm. A folder name with other characters than A-Z a-z 0-9 . _ - is neither used nor printed. The same holds for the name of the key file.
- An area that is reached through a link, anywhere on its path, is not used: STOP, and nothing is written. A status.json that is a link is not written either.
- A fingerprint is printed only in its usual form.

What it writes in status.json, how deep it looks, and everything else stay as they are.

| File | SHA-256 |
|---|---|
| Before: tools/after-compact.sh | c9e4530f48c546136306e8d6bbe1a1cf0135e45b686d1c871bdb096531afdeb0 |
| After: [after-compact.sh](after-compact.sh) | f0541d64603bdf61520cc1a8ea7c18dc44400db5154e9ef6f2f15d08f6bbf857 |
| [after-compact.patch](after-compact.patch) | 859d2de622122c5a61e2cced6f30c5c9aec74db48009fc6a011275479d082566 |
| [after-compact-status.test.sh](after-compact-status.test.sh) | 635e344e1bdc7d1b397b4ad9c7b1cc54d0d016367bfae94417186e4c7dcb5d3b |

**Tried:** 27 cases, two looks into status.json and four looks outside the repository, all as expected; each case also checks which files changed. The present hook fails 19 of these 33.

**In the 80 real repositories:** 63 areas in ten of them. Two agents are sent to a wrong area today, both in Site__Agent__Health: cl-1/health.shoulder and cl-1/health.ankle. No session is claimed by two areas. In no area does the status.json on dev name another session than its setup.json, so no wrong status was committed.
