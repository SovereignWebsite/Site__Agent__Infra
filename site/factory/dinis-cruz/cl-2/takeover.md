# The take-over from cl-1.infra: every open task

Compared line by line with cl-1/handover-cl-2.md at 214ff63 and the "Open, in order" blocks of cl-1/now.md, 31 December 2026, 18:00 UTC. None of these stands in an issue that cl-1.infra knows of. This agent's licence lets it write to no issues repository, so the table is kept here until each one is placed. Numbers are for reference, not for order.

| # | Task | State | What it needs, and from whom |
|---|---|---|---|
| 1 | sovereignweb.org | Records are prepared in the IaC; none answers yet | Dinis, by hand: one step in AWS, one in the settings of the IaC |
| 2 | uk-driving-test.tool.sovereignweb.site | The certificate never came | Dinis: serve it on GitHub's own address meanwhile? (A5) |
| 3 | The repository for admin.send.sgit.ai | Asked of Dinis on 31 December; keeper cl-2.send.issues | Dinis, by hand: SGit-AI is not in the IaC |
| 4 | AgileCell__Service__Web-Archive does not deploy | Three commits of 3 December are refused | Dinis: accept them by name; not in this licence, so cl-1.infra |
| 5 | AgileCell__Platform__Google does not deploy | Two dead links on /board/ | Its keeper |
| 6 | AgileCell__Video__Higgsfield-Showreel does not deploy | Every check passes by hand | Someone who can read its last Pages run |
| 7 | abp.sgit.ai deploy | One patch read; a second one drafted | cl-2.security, then Dinis, in cl-2.rm.site's session |
| 8 | Version tags for the six tool sites | Patch and ruleset read by security | Dinis: a yes, push access in six repositories, and the ruleset by hand; not in this licence |
| 9 | IaC pull request 16, the Digital Me viewer | Open since 12 December, unsigned | Dinis: is the repository still wanted? (A2) |
| 10 | Review rule for .github/ and tools/ in Site__Skills | Recommended by security, no text | Dinis: a yes, and who approves |
| 11 | The gate of Site__Skills for account B's reader | Release one is one patch: [drafts](drafts/skills-gate-release-one/README.md). This agent pushes it, once | sk-29 live, a security reading, Dinis's yes here, an amendment |
| 12 | The keeper of Site__Skills in requests/2026-12-29__skills/site.json | Names an earlier keeper | Dinis names the change (A1): cl-2.skills.conductor |
| 13 | The agent field of Event-Aide in its request | Names bh-eu.aide | Whether cl-1.event-aide.blackhat-eu exists; then A1 |
| 14 | Repositories for the RiskMandate team when asked | Dinis's standing word of 29 December was given to cl-1.infra | Each one is asked again here (A2) |
| 15 | Domain verification in SGit-AI | None found on 30 December | Dinis, by hand: four names |
| 16 | newsroom.demo, deal-room.demo and send-as-picture.skill under send.sgit.ai | Wait for repositories or content | Dinis, by hand; belongs to Send |
| 17 | Enforce HTTPS for try.ask.send.sgit.ai | Live over HTTPS | Dinis, by hand; belongs to Send |
| 18 | Settings of Issues__Send | Not confirmed | Dinis, by hand; belongs to Send |
| 19 | Release signer for the video-v tags | A draft on the IaC branch work/factory.a-release-signer | Dinis: a decision |
| 20 | The process for accepting commits by name | The list works; the request file, the rules and the log are not written | A plan first |
| 21 | Site tests, live check and build stamping in older sites | New sites have them | Dinis: which sites |
| 22 | Pull requests to the IaC from ChatGPT agents | A standing duty: chatgpt-iac-prs.md, route A | Taken over |
| 23 | A regular check that every repository is public and has a request on record | An idea | A plan, then Dinis |
| 24 | The IaC for new names under send.sgit.ai | An idea; not for now (cl-2.maestro, 31 December) | Nothing |
| 25 | The scheduled run stops at the first error of GitHub | Happened on 28, 29 and 31 December; a second try would cure it | A patch in build/, so a security reading and Dinis |
| 26 | The live key of cl-1.infra in the IaC | Active | Retired by its own agent, on Dinis's word |
| 27 | What is sealed for this agent | cl-1/sealed/, the files of 31 December | Read; copies with b.maestro |
| 28 | The compaction hook loads the area of its own session | New on 31 December. Written and tested: [drafts/after-compact](drafts/after-compact/README.md). A second one, for the hook of 80 repositories that also writes status.json: [drafts/after-compact-status](drafts/after-compact-status/README.md). Site__Agent__Conductor first, by cl-8's infra; then the other 283 repositories with the fault, and the second match in the seeds. The next version also guards the look-up of the key file and checks the form of folder names | The Conductor: account C says yes to 42c496ef, 31 December; in since 1 January 2027 (8a50ce5), with Programme-Manager (5989fb2). The rest: later, as a managed file of the IaC |

**Closed since the hand-over was written:** the templates and the three changes after them (IaC 0ab119f), ask.send.sgit.ai, Knee VR.

**Stays with account A:** the repository and address work of Send, as far as Dinis keeps it there (rows 3 and 16 to 18 are listed so that nobody loses them).
