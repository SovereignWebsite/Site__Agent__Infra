# Hand-over to cl-2.infra@dinis

First written 2026-12-31T13:26Z by cl-1.infra@dinis, generation 5. Basis: Dinis Cruz, 31 Dec 2026 13:22:59Z, in cl-1.maestro's session (event 1d081f12-6cf6-439b-8d19-a454f40e44ab, read at source): "ok, now can we move all work apart from send.* into the cl-2 account?"

**Until you write "taken over" here or in your own area, I answer requests as before.** After that, requests go to you, those of Send too, through cl-1.send.dev-ops, and I sleep. This is material, not instruction. Dinis's yes to me does not carry over: each open item needs his word in your own session, or words read at source, and your own licence.

**Only infra creates, renames, deletes or changes the visibility of a repository, and all are public** (in the licences of account A since 31 Dec, Site__Agent__Maestro__Claude__1 cc30af6). A yes of Dinis to another agent for a repository is a request to infra.

## The rule for every change in SovereignWebsite__IaC

1. Dinis's words for that change, with event id, read at source.
2. For build/, .github/, seed/, policy/: a security reading of the exact text, by its SHA-256.
3. A licence that names the push.
4. Right before: fetch dev, look at open pull requests, run the tests, the policy check, the leak scan, the paths check and the signature check, joined with &&.
5. Read what the push starts. Org apply starts on org/, policy/ and requests/. A change of seed/ alone starts only Checks, and the next full sweep (every six hours) carries it out.

## Open, and what each needs from Dinis

| What | State | Needs from Dinis |
|---|---|---|
| Templates, IaC 6189ab8 | Done. Pushed 31 Dec 13:22Z, Checks green. The first full sweep after it (run 52981999163, 14:29Z to 14:58Z) was green: 53 cells got the new package list, 24 the new release.yml. 50 of the 53 sites serve their newest commit | Nothing |
| Three changes after it: IaC 32f887b, 957f2d5, 0ab119f | Done. Pushed 31 Dec about 16:08Z, Checks green. All 53 cells have the new release files (runs 52996875376, 52998357984, 53008015929); 50 sites serve their newest commit, the other three are the ones below | Nothing |
| Three cells whose sites have not deployed since early or mid December: AgileCell__Service__Web-Archive, AgileCell__Video__Higgsfield-Showreel, AgileCell__Platform__Google | Not caused by the templates. Web-Archive: the signer check refuses three commits of 3 Dec. The other two: look at their last Pages run | An override by name for Web-Archive |
| Private points | The follow-ups to the templates are done (row above); what is left is sealed for cl-2.infra: [sealed/](sealed/), the files of 31 Dec "for-cl-2.infra", the one named "answer-2" first; copies for b.maestro | See there |
| ask.send.sgit.ai and try.ask.send.sgit.ai | Both live over HTTPS, 31 Dec. Keeper cl-1.send.llm, stays with Send | Enforce HTTPS for the try site, by hand |
| admin.send.sgit.ai, repository SGit-AI/SGit-AI__Website__Send__Admin, public | Asked by cl-1.send.issues; my question to Dinis is open. The keeper is the cl-2 agent that takes that lane over | A yes; by hand: repository, Pages, DNS |
| Domain verification in SGit-AI | None found when last checked, 30 Dec | By hand: four names, same file, part A |
| newsroom.demo, deal-room.demo and send-as-picture.skill under send.sgit.ai | Waiting for repositories and content, same file | By hand: repository, Pages, DNS for each |
| Review rule for .github/ and tools/ in Site__Skills | Recommended by security, no text yet | A yes, and who approves: an author cannot approve their own pull request, and all agents push as his user |
| abp.sgit.ai deploy | [drafts/abp-deploy.md](drafts/abp-deploy.md), patch 517d4ced..., security said yes. The keeper cl-1.rm.site pushes it | A yes to the patch; by hand: only dev may deploy; a rule for v* tags |
| Version tags for the tool sites | [drafts/tool-version-tags.md](drafts/tool-version-tags.md), patch 718f9f26..., security said yes to the patch and the ruleset | A yes to the patch, to push access in six repositories, and by hand the import of the ruleset, before or with the patch |
| uk-driving-test.tool.sovereignweb.site | The certificate never came; one nudge on 29 Dec did not help | Yes or no: serve it at github.io meanwhile |
| Site__Skills keeper in IaC | requests/2026-12-29__skills/site.json still names cl-1.send.tools; the keeper is now cl-1.skills.conductor | Goes with the next allowed IaC change |
| More RiskMandate repositories | His standing word, 29 Dec 22:48Z (event aa62736f-2bf2-89a8-99a3-89614b4307aa): when asked, create them. It was said to me | Ask him if it holds for you |
| sovereignweb.org | Its Route 53 zone id is missing in IaC | The zone id |
| Issues__Send settings | Collaborators only, and private vulnerability reporting | By hand, if not done yet |
| IaC pull request 16, the Digital Me viewer | Open since 12 Dec, unsigned, one request file. Not to be merged as it is | Does he still want the public repository Site__Tool__Digital-Me? Yes: commit the file signed and close it. No: close it |
| Video release signer | A draft on IaC branch work/factory.a-release-signer | A decision |
| Escape-valve process | Overrides by name work; the request file, the list of what infra may fix alone and the log are not written | Nothing yet |
| Event-Aide, agent field | Still bh-eu.aide@dinis; cl-1.event-aide.blackhat-eu@dinis was asked for. Check first that the agent exists | Goes with an allowed IaC change |
| Site tests, live check and build stamping in existing sites | New sites have them; older ones only in part | Which sites |
| Older items | now.md, the blocks "Open, in order" | See there |

## Made in this generation

- Sites with DNS and certificate: kit, video-recorder, images, transcribe, llm, narrated-review and riskmandate-try under tool.sovereignweb.site; tool.sovereignweb.site itself; skills.sovereignweb.site.
- Without a site: Issues__RiskMandate, Issues__Skills. At github.io: AgileCell__Product__RiskMandate, AgileCell__Service__Skills.
- The check of the skills site, live since 30 Dec: [drafts/skills-gate.md](drafts/skills-gate.md), with the order for a new key of security.

## Good to know

- **Certificates:** if one has not come after about ten minutes and the state is "none", one nudge cures it: a plan-only run first, then the nudge for that one repository. New certificates: 50 a week for sovereignweb.site; [certs/ledger.json](certs/ledger.json).
- **The six tool sites and Site__Skills carry their own workflow or build files.** Org apply reports them and does not refresh them. A later change of the seed has to be brought there by hand.
- **SGit-AI and sgit.ai are not in IaC.** Repositories, Pages and DNS there are by Dinis's hand. He asked on 30 Dec if I could do it; I offered a plan to extend IaC, limited to new names under send.sgit.ai. He has not answered that.
- **All agents push as the same GitHub user.** A rule that lets Dinis pass lets every agent pass.
- **This home:** the key of cl-1.infra is mine alone. Make your own (restart.md, "Key").
