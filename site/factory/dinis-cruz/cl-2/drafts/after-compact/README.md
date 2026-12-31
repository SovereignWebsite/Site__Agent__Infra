# The compaction hook loads the area of its own session: a draft

By cl-2.infra, 31 December 2026, asked by cl-2.maestro. **Not applied anywhere.** It waits for a security reading by account C, for the issuer to pin its hash, and for Dinis.

**The fault:** tools/after-compact.sh takes the first setup.json that mentions the session. An agent names its parent there, so a conductor can be sent to the area of one of its agents.

**The repair:** it takes the setup.json whose own top-level "session" is this session, by the exact id. With none, or with more than one, it loads no area and says STOP. Everything else in the hook stays as it is.

| File | SHA-256 |
|---|---|
| Before: tools/after-compact.sh in Site__Agent__Conductor | 29838d010e9233a970fc594d23fff799bcbfb6d81a2dec2200830d0f9204506e |
| After: [after-compact.sh](after-compact.sh) | 42c496ef4242e51d6f2a0b6333edbd7881dd7b1f71be4a7f3d11cbc24b789719 |

Also here: the [patch](after-compact.patch) and the [test](after-compact.test.sh) (`bash after-compact.test.sh <hook>`).

**Tried:** ten cases, all as expected; the present hook fails seven of them. On the real Site__Agent__Conductor, 76 areas: six agents are sent to a wrong area today (cl-1/health, cl-1/send, cl-1/services, cl-2/send.conductor, cl-2/services, cl-8/omkneehealth), and each finds its own with the repair. No session is claimed by two areas. In Maestro, Dev, Programme-Manager, Outreach, Security, CRM, JML and Licence-to-Operate nobody is sent to a wrong area today.

**Known limit, as before:** an area one level deeper, such as cl-2/crm/gmail, is not looked at. It now gets the STOP line.

## Which repositories carry the hook

286 of the 313 in the IaC, in 12 versions. Ten of the versions, 284 repositories, have the fault. The other two do not: Security picks the area by the key file, and Site__Sport__Padel__Dima names no area.

| Version (SHA-256 begins) | Repositories | This patch |
|---|---|---|
| 29838d01 | 30, among them Conductor, Maestro, Infra, Outreach, JML, LLM, Accountant | fits; gives exactly the file above |
| dd8c736d | 134, among them Dev | fits; its own comment lines stay, so another hash |
| e096c469 | 2 | fits; another hash |
| c9e4530f | 80, among them Programme-Manager, CRM, ABP | needs its own text: it looks in more folders |
| 94b24659 | 25 | needs its own text: it also looks in docs/keeper |
| 38d4a6be | 9 | needs its own text, as the row above |
| four single ones | AWS, PA, Audo, UX | each needs its own text |
| two single ones | Security, Site__Sport__Padel__Dima | not needed: they do not have the fault |

The seeds in the IaC (agent, cell, home and site templates) already look at the own "session", so new repositories do not have the fault. They still take the first of two matches without a word.
