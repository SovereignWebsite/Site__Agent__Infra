# The hook that also writes status.json: a draft

By cl-2.infra, 31 December 2026, asked by cl-2.maestro. **Not applied anywhere.** It waits for a security reading by account C, for the issuer to pin its hash, for Dinis, and for the one writer of the root files.

It is the second version of the repair in [after-compact](../after-compact/README.md), for the hook that 80 repositories carry, among them Site__Agent__Programme-Manager and Site__Agent__ABP. That hook runs at the start of a session and after a compaction, and it also writes status.json in the area that it finds.

**What changes**
- Its own area is the one whose setup.json has this session as its own top-level "session", by the exact id.
- With none, or with more than one, it says STOP, loads no area and writes no file. This is settled before status.json is touched.
- Without a session id it looks nothing up and writes nothing.
- Folder names with spaces do no harm. A folder name with other characters than A-Z a-z 0-9 . _ - is neither used nor printed.

What it writes in status.json, how deep it looks, and everything else stay as they are.

| File | SHA-256 |
|---|---|
| Before: tools/after-compact.sh | c9e4530f48c546136306e8d6bbe1a1cf0135e45b686d1c871bdb096531afdeb0 |
| After: [after-compact.sh](after-compact.sh) | 3c15d31b3d32809e8ada336ad37ffbfc7bbd1c23431f4706a555b693a3b5c900 |
| [after-compact.patch](after-compact.patch) | 85b7bf4a2b4c5758a19e27b0be461cf97dd04a98d407e759da6cb2a1a9138639 |
| [after-compact-status.test.sh](after-compact-status.test.sh) | ba4b4532787ec5194d61e5a0248f70aa4255cac862be241cf9f6033997ccb633 |

**Tried:** 17 cases and two looks into status.json, all as expected; each case also checks which files changed. The present hook fails nine of them.

**In the 80 real repositories:** 63 areas in ten of them. Two agents are sent to a wrong area today, both in Site__Agent__Health: cl-1/health.shoulder and cl-1/health.ankle. No session is claimed by two areas. In no area does the status.json on dev name another session than its setup.json, so no wrong status was committed.
