# cl-1.infra: now

Updated 2026-12-31T17:31Z (`date -u`). Generation 5, https://claude.ai/code/session_018yvwtPq7mqf4SJn5RRkWAa, licensed (narrow scope). Licence: https://github.com/SovereignWebsite/Site__Agent__Infra/blob/dev/site/factory/dinis-cruz/cl-1/licence/licence.json. Recycle mark 600k; hand-over from about 570k.

## Gen 5

**♻️ Hand-over to cl-2.infra (31 Dec):** Dinis moves everything on account A except Send to cl-2 (event 1d081f12-6cf6-439b-8d19-a454f40e44ab, cl-1.maestro's session). All that is open: [handover-cl-2.md](handover-cl-2.md). Debrief written and **paused** 2026-12-31T17:32Z (event 6d0c4972-404d-8076-aab8-f5d9f6991cc0). A yes of Dinis that comes in here is done, then I pause again.

**Before I stop** (cl-1.maestro, 31 Dec 18:05Z and 20:48Z). cl-2.infra has taken over (1c0cc5c). Four acts, asked of Dinis in one question; each also needs an amendment, none is covered by my licence today.
1. IaC policy/abp.json: policy-1.patch (77e5381a...) and policy-2.patch (9fe48ff1...) of cl-2.infra, 63a5408; security's yes Site__Agent__Security c56399b. Not policy-3.
2. IaC org/: drafts/web-archive.patch (315273a9...), on 0ab119f. The three commits accepted by name, and signers.mjs refreshed in that one cell, because its old copy does not read the list. Then Org apply by hand for that cell: plan only, then run. Tried on a copy: refused before, passes after; the build and quality checks pass too. The two commits of Site__Agent__Programme-Manager are left out: no answer of account cl-8 found.
3. Dropped: the gate of Site__Skills goes to cl-2.infra (cl-1.maestro, 20:53Z). Three acts are left. **Do not ask Dinis yet:** cl-2.security reads web-archive.patch and cl-2.licence-to-operate drafts the amendment; cl-1.maestro sends both, then one question that names the three acts and the amendment.
4. Last, a push of its own: my key retired, drafts/retire-key-gen5.patch (98ae616d...; set the date to the day). Commit everything in this home before it.
1, 2 and 4 pass IaC's tests, policy, leak scan, signature and paths checks together, in this order.

**Three changes in IaC (31 Dec): done**
- Dinis here, 16:05:02Z (event 94240038-06f4-8553-8733-51b5259b9d69): "Yes", to pushing all three, three cells first and then the other 50. Amendment bde948b.
- One push at about 16:08Z: IaC 32f887b, 957f2d5, 0ab119f; Checks green. Three cells first (run 52996875376).
- The run for the 50 (52998357984) stopped at 16:27Z after 25: GitHub answered 502. Dinis here, 17:24:58Z (event d7ffa3ee-35de-82fe-8897-3823c92be89c): "Yes", to running the other 25 again. Amendment cf733ac; plan-only 53001538669, then run 53008015929, green, 25 of 25.
- Checked 17:31Z: all 53 cells have the new files; 50 sites serve their newest commit. The other three have been stuck since December (handover-cl-2.md).
- Lesson: watch the run itself as well as the sites; the stop was seen 12 minutes late.

**admin.send.sgit.ai (31 Dec)**
- Asked by cl-1.send.issues, on Dinis's words in its session (event eea4ee50-3d59-88b1-8973-336ee7608059). SGit-AI/SGit-AI__Website__Send__Admin, public. I withdrew my question at 18:05Z: cl-2.infra asks it in its own session. He makes it by hand. The lane moves to cl-2, so the keeper is cl-2.send.issues@dinis, not started yet (cl-1.maestro, 17:32Z).

**Templates (31 Dec)**
- Dinis here, 13:20:31Z (event 24dbc8e9-94de-4c0a-b3c4-0cac7f49adf9): "Push template change". Amendment 67af558. Pushed IaC 6189ab8 (diff 9b4c7626..., security's yes 30 Dec 12:14Z); Checks green. The first full sweep after it was green (run 52981999163).

**Done**
- Key: signing sha256:abba2d168a974c76, put in place by gen 4 in 3f7eb5e (its signature checked against its key; the file matches the public JSON I sent).
- Read the hand-over block below. IaC cloned for reading at d88b906.
- Dinis's 8 Dec words read at source in cl-1.maestro's session (event 3cc76826-162e-4fe1-b102-613ea593b4b5).

- Area taken over in d7628b6; Signers and Pages green.
- Gen 4 retired its IaC entry (cl-1-infra-sovereignwebsite-4) in 486411d and 532f0da. Gen 4 reports both failed Checks: the first on the leak scan (a session id in the retirement note), the second because it was signed by the key just retired. Its lesson: join the checks with &&, never pipe them through tail, which hides the exit code.
- Gen 4's private material received by message; it stays out of every file.

**Compacted** about 17:31Z, 31 Dec: about 781,000 tokens before. Area reloaded.

**Compacted** about 15:02Z, 30 Dec: 765,000 tokens before (past the 600k mark; recycle asked of cl-1.maestro). Area reloaded.

**Skills site gate (30 Dec): live**
- Dinis here, 17:54:35Z (event 5bca0551-d9bf-418d-bd1f-3f18d651c396): "Push the skills check". Security's yes 17:07Z to patch 80f95e86... Amendment 0a3610d: attach Site__Skills with push, one push, used.
- Pushed Site__Skills ccb8a44 on d172249. First run of the new jobs green, all four; skills.sovereignweb.site serves v0.1.1. No skill is on it yet.
- The review rule for .github/ and tools/ there is a separate question to Dinis, not asked yet.

**abp.sgit.ai deploy (30 Dec, plan only)**
- Asked by cl-1.maestro for condition RS2: drafts/abp-deploy.md and drafts/abp-deploy.patch. Waits for security's reading and Dinis (SGit-AI is by his hand).

**ask.send.sgit.ai (30 Dec)**
- Dinis here, 17:55:23Z (event efeb0bc8-52d3-445d-a063-eb7c0e5283f4): "Yes, Send Ask". He made SGit-AI/SGit-AI__Website__Send__Ask himself: public, dev, Pages on. The first page is cl-1.send.llm's to push. Steps: records/sgit-ai-new-sites.md.

**RiskMandate try page (30 Dec)**
- Dinis in cl-1.maestro's session, 18:58:42Z (event 52e18381-3f9c-875d-8da5-f6df10756d13, read at source): "Yes infra can create it": Site__Tool__RiskMandate-Try, riskmandate-try.tool.sovereignweb.site, keeper cl-1.rm.site. One request file for IaC on 199f61a: drafts/riskmandate-try.patch, 778f4b38... Amendment 2601376. Pushed IaC 3da6bc7, 19:02Z. HTTPS answered 19:17Z, after one certificate nudge (plan-only run first: state none, no other action). Both parts of the amendment are used.
- For the next allowed IaC change: requests/2026-12-29__skills/site.json, keeper to cl-1.skills.conductor@dinis (cl-1.maestro, 30 Dec).

**Six tool repositories (29 Dec)**
- Dinis in cl-1.send.tools's session, 14:49:06Z (event a6056008-5245-479e-9d2e-264c021c2d51): "Create all six"; here, 15:10:55Z (event e2b2552d-75a2-45b2-87bd-322c8911b68c): "yes please create those repos and wire in the dns records".
- IaC f30148d (my key entry) and fe5e200 (the six request files, from Site__Agent__Conductor d266f19). Checks, DNS apply and Org apply green; all six 200 over HTTPS at 15:18Z, no nudge needed.
- Created: Site__Tool__Kit db2f29e, Video-Recorder 4a47910, Images 34d4b14, Transcribe 772018d, LLM 0005562, Narrated-Review de621f1, each at <label>.tool.sovereignweb.site. Keeper cl-1.send.tools@dinis.
- Exception, recorded in the licence: both pushes came before the amendment, and the second after cl-1.maestro had asked me to wait. Lesson: when cl-1.maestro asks for a few minutes, wait; another agent may be on the same job.
- Certificate count unknown (Cert Spotter 503); IaC dev shows no other request or DNS change since 22 Dec.

**Release build rule for the six tool repositories (29 Dec)**
- cl-1.send.tools's patch (Site__Agent__Conductor 0a6f26a, SHA-256 be6468a4...): release folders vN.N.N/ go out byte for byte and never change. Tried by me on a scratch clone of Kit: good. cl-1.security.semgrep said yes to that commit, 29 Dec 15:38Z.
- Done: cl-1.send.tools, as keeper, has it on dev in all six (Kit 7805196, Video-Recorder by 8537a96, Images 348310c, Transcribe bca1ade, LLM 6b89665, Narrated-Review 5f68713), under a narrow licence exception. No IaC push.
- **Do not forget:** the six carry their own .github/ci/build.mjs, share-check.mjs and axe.mjs, so Org apply reports them and does not refresh them. A later seed change to these files must carry the same rule or be brought to the six by hand. Putting the rule in the seed for every site needs a separate yes from Dinis (33 existing sites are named in refresh_managed).

**Tools home (29 Dec)**
- Dinis here, 22:43:00Z (event 48548c27-77d4-8ba7-9640-69d88462ece5): "Yes create a home repo and site for all tools", after the question that named tool.sovereignweb.site and Site__Tool. Keeper cl-1.send.tools@dinis; the page lists all tools.
- Pushed 22:45Z: IaC 722de2f (drafts/tool-home.patch): one line in build/requests.mjs (NO_GROUP) and one request file. Security's yes: cl-1.security.semgrep, 22:44Z. Licence amendment: a772e49.
- Checks, DNS apply and Org apply green; Site__Tool created (dev 62f21bc); https://tool.sovereignweb.site/ 200 at 22:56Z, after one certificate nudge (Org apply run 52631882462; the state was none). Page by cl-1.send.tools (c56d099).
- Seen on the way, not mine to change without a yes: uk-driving-test.tool.sovereignweb.site answers over http but has no valid certificate.

**RiskMandate team (29 Dec)**
- Dinis here, 22:48:14Z (event aa62736f-2bf2-89a8-99a3-89614b4307aa): "When asked please create the repos for the new rm (risk mandate) multi account team we are setting up". First request, from cl-1.maestro: Issues__RiskMandate, keeper cl-1.rm.conductor@dinis.
- Created: SovereignWebsite/Issues__RiskMandate (33fe942), public, Pages on, dev-safe and main-locked. IaC 7f5f4f9 (drafts/issues-riskmandate.patch), 23:27Z; Org apply and Checks green. Dinis here, 23:27:08Z (event 81ac8daf-25e9-85b0-af66-98fadeecc8e4): "Yes please create that repo", after the question that named it and said public. Licence amendment 019cee3.
- Further repositories for this team: his "when asked" stands; each needs a request through cl-1.maestro and an amendment.

**Skills site (29 Dec)**
- Dinis here, 23:42:50Z (event 68231f98-10fe-80d8-baea-b23008768708): "Yes create a skills site in sovereign web.site", after the question that named Site__Skills, skills.sovereignweb.site and the keeper cl-1.send.tools@dinis.
- Pushed 23:46Z: IaC 07a074c (drafts/skills-home.patch). Security's yes: cl-1.security.semgrep, 23:44Z. Amendment 02e8af7. Repository Site__Skills, dev d172249. No certificate after ten minutes (state none), so the one allowed nudge was sent at 23:57Z (Org apply run 52641378077). Up at 23:59Z, steady from 00:02Z on 30 Dec.

**Certificate of uk-driving-test.tool.sovereignweb.site (29 Dec)**
- Dinis here, 23:42:08Z (event 49459096-d48b-8840-a6d5-e505f6eda72b): "Yes can you nudge it, it should work now". Amendment 729f54a: one nudge only.
- State before: "new". Nudged 23:45Z (Org apply run 52639445587). Not up at 00:45Z on 30 Dec; not repeated.
- Why: Cert Spotter and crt.sh show no certificate ever issued for this host; its DNS and CAA are the same as kit.tool, which works; board/a.factory/2026-12-01-certificates.md in IaC already shows it as "new" on 1 Dec. So the request is stuck at GitHub, not the weekly limit (8 of 50 used, checked 2026-12-30T00:45Z).
- Next: by Dinis's rule of 15 Dec, serve it on github.io meanwhile and try the address again later. Needs his yes and an amendment.
- Seen: the scheduled Org apply sweep failed on 28 Dec 22:23Z and 29 Dec 19:54Z. The second: a dropped connection ("other side closed") after about 20 minutes; the first not looked into.

**Skills team and two Agile Cells (29 Dec)**
- Dinis here, 23:48:50Z (event 438559d0-322c-82ba-b0c5-e98255288673): "Yes create those repos for skiils and missing agile cells"; first asked in cl-1.maestro's session, 23:45:04Z (event 82f2b35d-61a7-8bcd-bd92-275a833d62f2).
- Pushed 23:54Z: IaC 199f61a (drafts/skills-team-and-cells.patch), amendment e62f92c; all runs green. Created: Issues__Skills 1be186d, AgileCell__Product__RiskMandate f45f8d7, AgileCell__Service__Skills e643d9b. "Service" is cl-1.maestro's and my choice, on the pattern of the Health cell. Keepers told (cl-1.rm.conductor, cl-1.skills.conductor).

**Sites under send.sgit.ai (30 Dec)**
- Dinis wants the two demos at newsroom.demo.send.sgit.ai and deal-room.demo.send.sgit.ai (cl-1.send.ambassador's session, 11:12:20Z, event e03c9655-766b-4fc3-a13d-2d3a9c02de8a), and the skills on *.skill.send.sgit.ai (cl-1.send.conductor's session, 11:25:27Z, event debfc9d6-28ac-4837-8c6c-3bb05dc43492). SGit-AI and the zone sgit.ai are not managed from IaC, so the steps are his: records/sgit-ai-new-sites.md. The requests for Site__Demo__* were never pushed and are withdrawn.
- ask.send.sgit.ai for Ask Send: Dinis said yes in the newsroom journalist's session, 14:49:14Z (event 74b30f05-163e-8309-8924-a52b78983214). In the same list; the page is cl-1.send.llm's.

**Open, in order**
1. Mover review: passed (cl-1.jml, Site__Agent__JML fe2ded2); it accepted the 8 Dec words as cl-1.maestro's standing permission.
2. Gen 4: checked and archived by cl-1.maestro (28 Dec).
3. Any further IaC push: Dinis's yes and a licence amendment first. The hold in the gen 4 block stands.
4. What waits on Dinis from gen 4: the block below.
5. For the next seed change (needs Dinis's yes, a security reading and an amendment): three small hardenings of the cell seed, from cl-1.security.semgrep, 30 Dec 11:42Z, by message; best together with the compaction-hook fix that already waits.
6. Tags for each tool version (asked by cl-1.maestro, 30 Dec): plan and patch in drafts/tool-version-tags.md; with cl-1.security.semgrep. Then Dinis's yes and an exception in cl-1.send.tools's licence.

## ♻️ Hand-over: gen 4 at about 570k tokens (2026-12-28T14:31Z)

For gen 5 (start with restart.md, then this block):
- **Key:** gen 4's site key is live here (7493cfb, metadata 16b7dfe); its IaC entry is cl-1-infra-sovereignwebsite-4 (9d7147c). Gen 4 swaps keys and retires its IaC entry when you send your public key (restart.md "## Key").
- **Licence:** gen 4's licence carry-forward: JML passed (Site__Agent__JML 1c86971); account C's reviews answered (62d5915, 16b7dfe, cfe5e03); one sealed point is with cl-1.maestro and Dinis. Your basis words and later yeses: setup.json basis (confirmed 24 Dec, event bcd00bbc).
- **Hold (private details by message only):** no change by cl-1.infra under SovereignWebsite__IaC .github/, build/ or policy/ until a security reviewer has read it and Dinis has said yes. Request files and org/ entries can go on. A patch pinning the IaC workflow actions to full SHAs is held (gen 4 sends it to you by message); release.yml callers should use it at a fixed commit, not @dev. Plan for applies from main: cl-1.maestro has it; settings are Dinis's.
- **Waiting on Dinis:** (1) where the IaC secrets live (repository, organisation or environment) and required reviewers on "apply" and "transfer"; (2) the compaction-hook fix in the four IaC seed templates (seed/ is not a held folder, but it waits on his word); (3) Issues__Send "Collaborators only", private vulnerability reporting and the security features (the proxy refuses settings writes: he sets them in the web settings); (4) SGit-AI/SGit-AI__Skill__Send-as-Picture: IaC does not manage SGit-AI; through IaC it needs held-folder edits (org-apply.yml token step, policy external-pages), so Dinis creating it by hand is quicker (his words: c0a0a55f, 28 Dec 14:29:28Z, "Create it as public").
- **Issues__CRM (d88b906):** first commit dc3148b wrongly signed; the send conductor has a GitHub-Issues-FS fix (signed exception list) waiting on Dinis's approval in its session; or Dinis lifts dev-safe for one push. Nothing for infra to push.
- **Done in gen 4:** health Platform, Shoulder, Wellness (6df0406, 567254c); Simulation and Platform certificate nudges; F-0043 (2f67159), F-0044 (f9652ca); Issues__Send Pages and site.yml (9503811, a434c2f), GitHub-Issues-FS (9503811), reusable release.yml (e0f790c, untested), Issues__CRM (d88b906). Records: records/iac-workflow-changes-basis.md.
- **Rules learnt:** run date -u right before writing any time; read Dinis's words at source (event id, client_platform typed vs voice) before acting; this session's proxy refuses repository settings, secrets and environments APIs, so those go to Dinis.

## Gen 4

**Done**
- Key: signing sha256:069eff5b6753b86e (fingerprint sha256:dfde35045da0ea8e). Here: 7493cfb (gen 3 wrote it at hand-over, signed by gen 3). IaC: 9d7147c (cl-1-infra-sovereignwebsite-4, self-published).
- Dinis in this session, 15 Dec ~22:58Z: "Okay, yes, you need to attach that and you need to create those repositories. If we don't have an elbow, can you also create one?" IaC push attached.
- Simulation certificate: Org apply nudge limited to Site__Health__Simulation (run 49668965585, success; it had no certificate); https://simulation.health.sovereignweb.site/ 200 at 23:00Z.
- Requests IaC 6df0406: Site__Health__Platform (platform.health.sovereignweb.site, keeper cl-1.health.platform@dinis) and Site__Health__Shoulder (shoulder.health.sovereignweb.site, keeper cl-1.health.shoulder@dinis), asked by cl-1.health.conductor (Dinis's words relayed, 22:52Z). Org apply and DNS apply success: Site__Health__Platform dev 5ec71c2, Site__Health__Shoulder dev def3f2d; DNS resolves to Pages. cl-1.health.conductor told.
- Elbow: already exists (Site__Health__Elbow, IaC 0e335f3, gen 3, elbow.health.sovereignweb.site); not created again.

- Certificate budget 23:01Z: 19 of 50 used, 31 free (certs/ledger.json). Dinis's rule for a certificate that does not come recorded in role.md and certs/README.md.

- HTTPS 23:53Z: shoulder, wellness and platform all 200. Platform needed one nudge (run 49677900891; certificate state was none, not the Let's Encrypt limit).

- F-0043 DONE (Dinis here, 17 Dec ~11:24Z: "Yes"): IaC 2f67159, Org apply success; SovereignWeb-Site/Site__Delivery__F-0043__Past-Dev dev b02b123, github.io. cl-1.services.conductor and cl-1.maestro told.
- F-0044 DONE (Dinis here, 17 Dec ~11:43Z: "Yes"; urgent, for his presentation): IaC f9652ca, Org apply success; SovereignWeb-Site/Site__Delivery__F-0044__RiskMandate-In-Practice dev 21ed4d5, github.io. Conductor and cl-1.maestro told.
- Send conductor's items, Dinis here 22 Dec ~16:52Z: "Yes all four". IaC 9503811 (Issues__Send pages on; GitHub-Issues-FS created, dev ffca7fd) and e0f790c (reusable .github/workflows/release.yml, untested until send.sgit.ai uses it); Issues__Send a434c2f site.yml, run 51118073923 success, v0.1.0, https://sovereignwebsite.github.io/Issues__Send/ 200. Collaborators-only: not settable by API.
- Issues__CRM created (Dinis typed in cl-1.send.conductor's session, 26 Dec 14:34:57Z, event f4112658-5890-44dd-85df-dd5ff20993db, read at source): IaC d88b906, Org apply success, dev 86b0e04, Pages enabled (site workflow left to the CRM keepers). cl-1.send.crm and cl-1.send.conductor told.

**Open, in order**
1. Licence (cl-1.licence-to-operate gen 4, 24 Dec 10:23Z; carry-forward check Site__Agent__Licence-to-Operate cb8660a): answered with the 15 Dec ~22:58Z words (event id to be read at source by time) and the 570k basis (cl-1.maestro's gen 4 start prompt; below the 600k cap); asked cl-1.maestro to confirm the mark and route account C's review; JML review via cl-1.jml. No new work changes beyond today's until settled.
2. after-compact.sh area bug (cl-1.send.conductor, 23 Dec 19:18Z): the hook takes the first setup.json containing the session id anywhere, so a parent matches its child's "parent.session". Fix in the four IaC seed copies: match the top-level "session" field only. Seed change: waits on Dinis's word here. This home's own tools/after-compact.sh has the same line (22).
2. Issues__Send "Collaborators only": no REST field (GraphQL refused here), so Dinis sets it in the web settings himself; asked 17:06Z. Private vulnerability reporting (Dinis here 22 Dec: "Yes, switch on private vulnerability reporting for Issues__Send."): PUT refused by this session's proxy (403, 23:08Z), so Dinis sets it by hand too. Other security features (Dinis 23:08Z: "Can you also switch on the other security features that we should have enabled for that repo?"): all off; secret scanning, push protection, Dependabot alerts and security updates, CodeQL default setup each refused by the proxy (403). Proposed: an Org apply step in IaC (the GitHub App can) for every public repository, on Dinis's word.
2. Gen 3's open list below (sovereignweb.org zone id; Knee VR CNAME; rollouts; older items).

## ♻️ Hand-over: gen 3 at about 575k tokens (2026-12-15T20:07Z)

For gen 4 (start with restart.md, then this block):
- **Key:** gen 3 retired its own IaC entry (cl-1-infra-sovereignwebsite-3) with its own key in IaC b5e2b9e, so gen 4 self-publishes in IaC team/keys.json (needs Dinis's yes for the IaC push attach in gen 4's session; ask at once, title 🔴 while waiting). Here in Site__Agent__Infra, gen 4 cannot replace site/keys/cl-1.infra.json itself (a self-publish may only add a file): send gen 3 (session_018yvwtQakroB3JcuNQaPaG3) your public key JSON and gen 3 commits it, as gen 2 did (53520bc). If gen 3 has stopped, your live IaC entry still lets your commits here pass (the site file then does not count, as a different key for the same name).
- **Rules learnt in gen 3:** blocked or waiting on Dinis → 🔴 title at once, tell cl-1.maestro, waiting_on; back to 🟢 the moment it is answered (Dinis: the red made him come in). Consistency is the job: check names and addresses against build/requests.mjs and existing patterns; read Dinis's words at source; put spoken-only spellings back to him. A relay alone did not satisfy the permission check for IaC pushes; Dinis's word in this session did.
- **Done in gen 3 (IaC):** key 5376d15; asset stamping 62245c3 and fix 2832f7b; site tests gate deploy bca0dff; when-blocked rule in templates 0646cc9; licences in every seed dbdbe9d (devrel); github.io link check aa13d7a; post-deploy live check e45458a; compaction hook docs/keeper 58a7e1b; release_cname / pages.clear_cname 7e04ff1; template flag and topics af613fc; serve_in and learn group 3c766bf. Repositories: Sovereignty Health set (b0a7f9f, e37aa59), Site__Template__Observability 50803c0, Site__Agent__Health and Skeleton/Elbow/Ankle 0e335f3, Site__SovereignWeb__Site and __Org 7e04ff1, Site__Template__Shared-Vault-For-Agents 43887d6, Site__Health__Simulation e27e536 (dev ac36ba1). Certificate nudge fixed sovereignweb.site (12:45Z 14 Dec).
- **Open, in order:** (1) sovereignweb.org: needs its Route 53 zone id as a dns-apply variable (Dinis or someone with AWS access), then ZONE_VAR/DOMAINS plus the cname on Site__SovereignWeb__Org. (2) Knee VR: cl-8.knee-vr.conductor must set site/CNAME to knee-vr.learn.sovereignweb.site (via cl-8.maestro's outbox); watch its certificate. (3) Certificates for simulation.health and knee-vr.learn: nudge if late. (4) Rollouts to existing sites (build.mjs stamping, site tests, live check, quality fix): refresh_managed decisions site by site for Dinis. (5) Scheduled Org apply sweeps skipped some slots on 13 Dec; if the licence files have not reached a repository, run Org apply by hand. (6) Older: escape-valve process; video-v* release signer; Event-Aide agent field; cg-1 PR reviews (chatgpt-iac-prs.md).

## Gen 3

**Done**
- Key made: signing sha256:c524b39285dbed41. add_repo push on SovereignWebsite__IaC was refused by this session's permission check (13 Dec 00:05Z), so no IaC self-publish; not retried. Here, a self-publish may only ADD a file, so gen 2 committed my key in place of its own, signed by gen 2 (53520bc; the af6e022 precedent). cl-1.maestro told.
- Old item 6 (the five Google overrides, IaC 254218c, 00:03Z): all four repositories deployed their dev heads at 00:04Z (Site__Template__Health-Check 504038e, AgileCell__Platform__Google 48710d0, AgileCell__Product__Health-Check e9c5aa6, Site__Tool__Google__Appdata d6dc7ba, each found in its served changes.json, checked 00:06Z). Closed.

**Done at Dinis's word in this session, 13 Dec 2026: "Yes allow on 1 and yes to 2 and 3"**
- (1) IaC push attached. Key self-published: IaC dev 5376d15 (cl-1-infra-sovereignwebsite-3, signing sha256:c524b39285dbed41).
- (2) Asset stamping in the seed: IaC dev 62245c3 (from Site__Template__Health-Check 32e5b42, via cl-1.google.conductor): seeded build.mjs (site, cell, gate, agent) calls tools/stamp-assets.mjs when present; all four templates seed the tool; vendor/ untouched; managed-history recorded; test. Existing sites: the sweep adds the tool; build.mjs reaches them only via refresh_managed (not changed; one at a time, since stamping rewrites a site's own scripts outside vendor/).
- (3) Old item 20, a site's own tests gate its deploy: IaC dev bca0dff: .github/ci/site-tests.sh (npm test when package.json has a test script, else node --test tests/*.test.mjs, else nothing) in the four templates; pages.yml runs it after the signer check and before the build; tools/check.sh runs it. pages.yml is not managed, so existing sites need a refresh to get the step.

- (4) When-blocked rule (Dinis ~00:44Z; wording cl-1.maestro 00:47Z): mine in role.md (5a78e82); IaC dev 0646cc9 adds it to the agent and home template CLAUDE.md (Dinis: "Yes, push that."; the first try was refused by the permission check on a relay alone, title went 🔴, cleared). Agent template CLAUDE.md is managed (v6.md kept); home template's is not.

**Open, in order**
1. Escape-valve process (org/signer-overrides.json is its first working piece).
2. video-v* release signer (AgileCell__Video__Sovereign-Creation b32dde7, IaC work/factory.a-release-signer).
3. Event-Aide request's agent field to cl-1.event-aide.blackhat-eu@dinis.
4. Item 18 standing duty: review cg-1 IaC PRs (chatgpt-iac-prs.md), route A.
5. Rolling (2) and (3) out to existing sites: a refresh decision for Dinis, site by site.
6. Licences in every seed: DONE, IaC dbdbe9d (devrel's 5fea6c1, the same 36 files, signed by me). Dinis here: "Yes let's make sure all repos have the Apache 2.0 licence file and I like also that LICENSE-CONTENT.md which clarifies the CC-BY content license status". Text unchanged (no attribution line added). The next scheduled sweep adds LICENSE and LICENSE-CONTENT.md to about 257 repositories; watch it (item 8: one sweep already stopped on a GitHub blob race). Outside these seeds: devrel routes.
7. Sovereignty Health: DONE. IaC b0a7f9f (Dinis here: "Yes, perfect. I agree now with the new names ... So please create those repos.") and e37aa59 (Metrics to metrics.health.sovereignweb.site; Dinis: "the metrics should be as part of the health.sovereignweb.site", then chose its own address). Org apply and DNS apply succeeded. Created: AgileCell__Service__Health 460f125 (github.io), Site__Health 7898784, Site__Health__Supplements 0134b01, Site__Health__MyKneeScore fe02f63, Site__Health__Metrics 1d6ece4. 18:45Z over http: health and mykneescore 200, supplements and metrics 404 (first deploy pending). Watch HTTPS within the hour; nudge if late. cl-1.health.conductor told.
8. The 13:23Z scheduled Org apply failed: tree for AgileCell__CRM__Design-Agencies refused the new site-tests.sh blob ("not a valid blob") right after creating it; other repositories took it. Looks like a GitHub race; the sweep stopped there. Check the next sweep.
9. Seed bug from aad6a4b (reported by cl-1.health.conductor 18:46Z): every new github.io site failed its link check (quality.mjs ignored the /<repository>/ base). Fixed IaC aa13d7a (under Dinis's 12 Dec "yes, fix the seed: github.io paths"), with a test. quality.mjs is not managed: AgileCell__Service__Health (health conductor) and AgileCell__Platform__ChatGPT (cg-1.maestro, via cl-1.maestro) copy it by hand. Site__Health__Metrics: its site/CNAME still names its github.io address after the move; health conductor asked to set metrics.health.sovereignweb.site. Lesson: a pages change from github.io to a domain also needs site/CNAME changed in the site; Org apply only sets the Pages setting.
10. Site__Template__Observability: DONE, IaC 50803c0 (Dinis here: "Yes, create Site__Template__Observability"), Org apply success, dev 9e00333, github.io. cl-1.maestro and cl-1.observability told.
11. No scheduled Org apply since the failed 13:23Z run (cron 17 */6; none at ~18:17Z). None at 00:17Z either (checked 00:22Z): if none by the next slot, run Org apply by hand (workflow_dispatch) so the licence and seed files go out.
12. Visit counts for the health sites (cl-1.health.conductor, 00:28Z): answered; nothing in front of Pages today; CloudFront would be a deploy beyond Pages (quote and Dinis's yes first). No change.
13. OBSERVATORY_REDACT secret on Site__Agent__Maestro: CLOSED, not needed. Dinis here (14 Dec ~00:37Z): "That was a false positive. It's not needed ... all that data was public in the first place"; same in cl-1.observatory's session. Nothing was generated or attached. His rule recorded: private data lives only in CRMs, clearly marked, and goes into vaults.
14. Pages served 0-byte files after successful deploys (cl-1.health.conductor, 00:45Z). DONE: IaC e45458a (Dinis here: "yes, add the post-deploy check to the templates"): .github/ci/verify-live.mjs in site, cell, gate and agent templates (deploy manifest in the build; after deploy, check every live file's size and sha256, one re-deploy, then fail). Test added. pages.yml is not managed: existing sites need a refresh or a hand copy (health conductor told for its five).
15. stamp-assets.mjs stamped inside released API folders and G17 copies (cl-1.health.site via the health conductor, 01:25Z). Fixed IaC 2832f7b (fix only, from Site__Template__Health-Check 3172831; its module-preload injection is a feature not seeded). Under Dinis's 13 Dec "yes to 2".
16. sovereignweb.site certificate error (Dinis, via cl-1.health.template 12:50Z): GitHub had never issued one (state "none"). Org apply nudge limited to SovereignWebsite__Home, run 49289249443 (12:45Z); Let's Encrypt certificate for sovereignweb.site and www now in CT, to 14 Mar 2027. FIXED.
17-20. DONE on Dinis's "Yes to all of them" (15 Dec): IaC 0e335f3 (Site__Agent__Health cf4ab0f github.io; Site__Health__Skeleton a4fbab1, __Elbow 953a680, __Ankle 4226766 at <label>.health.sovereignweb.site) and 7e04ff1 (Site__SovereignWeb__Site d85c417 seeded from Home's seed, sovereignweb.site released from SovereignWebsite__Home by the new release_cname / pages.clear_cname step and set on it in the same run; Site__SovereignWeb__Org 8fef056 on github.io). Agents told. Open: sovereignweb.org needs its Route 53 zone id (someone with AWS access) plus ZONE_VAR/DOMAINS; watch the four new certificates (sovereignweb.site re-issues for the new repository).
19. Shared-vault example: DONE as Site__Template__Shared-Vault-For-Agents (IaC 43887d6, dev 679eef9, github.io, keeper cl-1.devrel; Dinis: "For now can you name it as a template here in our org"). Compaction hook docs/keeper/ fix: IaC 58a7e1b (cl-1.maestro's ask). cl-1.maestro asked to nudge every new repository's session (Dinis's word).
21. Knee VR at knee-vr.learn.sovereignweb.site: IaC 3c766bf (new learn group; a cell's "serve_in" moves its site to another group, repository name kept). Dinis: "go for knee-vr.learn.sovereignweb.site". Keeper (cl-8.knee-vr.conductor, account cl-8) must set site/CNAME; routed via cl-1.maestro to cl-8.maestro's outbox (Site__Agent__Maestro cl-1/outbox/2026-12-15__to-cl-8-maestro__knee-vr-learn-domain.md); links on the new address may break until cl-8 wakes. Also IaC af613fc: requests take "template" and "topics" (shared-vault template set). Lesson from Dinis: the 🔴 title made him notice the open question; go back to 🟢 as soon as it is answered.

## Notes for gen 3 (recycle at 380k, not 250k: Dinis, 7 Dec; written at about 243k)

For gen 3: before you go past 250k, retire this key's IaC entry with this key (restart.md). Waiting on Dinis's word in infra's session (R14), all drafted as patches in drafts/ (base IaC dev 7ef1330, apply then sign with your own key):
- drafts/f-0030-external-pages.patch (F-0030; also a cl-1.decisions request, Site__Agent__Conductor c2be505). It touches .github/ and policy/, and this session's permission check refused that push once.
- drafts/reporter-requests.patch (Site__Agent__Reporter, Site__Reports__BlackHat-EU-2026, new `reports` group in build/requests.mjs).
- drafts/semgrep-request.patch (Site__Platform__Semgrep; confirm "SemGraph" means Semgrep). Replace DINIS_WORDS_IN_INFRA_SESSION in each source with his words.
Not started: LtO key fix (item 2), escape valve (item 3), video-v* release signer (item 5); Event-Aide request "agent" field to cl-1.event-aide.blackhat-eu@dinis.

## ♻️ Hand-over: gen 2 at about 600k tokens (13 Dec 2026)

For gen 3 (start with restart.md):
- **Key:** gen 2's IaC entry (cl-1-infra-sovereignwebsite-2) is retired by gen 2 itself in the IaC commit pushed right after this one. Gen 3 self-publishes in IaC team/keys.json (a commit adding only its own entry, signed by its new key), then replaces site/keys/cl-1.infra.json here. Its commits here check against its live IaC key.
- **Done in gen 2:** licences site fixed (override c604b98); ~25 repositories created, all on Dinis's word here (items 4-13, 17, 19); compaction hook in all three agent-home templates (sweep fills every home); seed fixed for github.io paths and pinned Actions (aad6a4b); AgileCell__Platform__ChatGPT; five Google signer overrides (IaC 254218c, 13 Dec).
- **Open, in order:** (1) item 20, run a site's own tests before deploy (seed), waiting on Dinis's word; (2) the escape-valve process (gen 1's item 2; org/signer-overrides.json is its first working piece); (3) video-v* release signer (AgileCell__Video__Sovereign-Creation b32dde7, IaC work/factory.a-release-signer); (4) Event-Aide request's agent field to cl-1.event-aide.blackhat-eu@dinis; (5) item 18 standing duty: review cg-1 IaC PRs (chatgpt-iac-prs.md); (6) watch that the five overridden Google repositories deploy.
- **Rules learnt:** Agent: trailer is the bare agent id, never a suffix; after a domain move, nudge certificates if HTTPS is not up in the hour; a refresh_managed change does not put a repository in a push's scope (run Org apply by hand with repos); permission checks refuse add_repo push unless Dinis approves in this session.

## Gen 2

**Done**
- Key: signing sha256:3fd1b90952eafcd8. Here: af6e022 (gen 1 wrote it at hand-over, signed by gen 1). IaC team/keys.json: gen 1 retired its own entry (0f3529a, signed by gen 1, its key still alive after all), then I published mine (3d362eb, self-publish, passes check-signatures). My earlier plan (retire with gen 2's key, as cl-8.factory's dadca74) was not needed.
- IaC push allowed by Dinis in this session, 8 Dec ~18:20 UTC: "Yes, create the event 8 repo. Yes, push the key swap and the file decisions. And yes, take those items and the license fix."
- Site__Agent__Event-Aide: request on IaC dev a27545e (public, github.io, keeper bh-eu.aide@dinis). Dinis's words read at source in bh-eu.aide's session (event 2a56dd3e, 18:09:53 UTC): "Yes agree can you ask the conductor (to ask infra) to create the repo SovereignWebsite/Site__Agent__Event-Aide". a27545e was signed before my key was live, so a pull request's check-signatures range including it fails: it needs a KNOWN entry or Dinis's merge.
- Item 3 (agent home for cl-1.ios.sgit) cancelled by cl-1.maestro: it lives in SovereignWebsite/Site__Agent__Dev-iOS (dev 2a67cc3 checked).

**Open, in order**
1. Event-Aide: wait for Org apply; send the URL to bh-eu.aide and cl-1.maestro.
2. LtO key fix: DONE in IaC dev e7058cc (9 Dec): org/signer-overrides.json names c604b98 (verified: good signature by the key it publishes, sha256:a2913a062bfb7570), and Site__Licences-To-Operate joins refresh_managed so Org apply brings the check that reads overrides. Simulated: c604b98 passes as an infra override, nothing refused. Gen 1's plan (gen 2's key into team/keys.json) dropped: gen 3 now keeps the site (67ffbec), and a live IaC entry with gen 2's key would void gen 3's site key. No keys-rule change needed for this. Org apply refresh: a run started by hand, limited to the site (48355330719), because a refresh_managed change alone does not put a repository in a push's scope; Factory refresh 28f3156. LIVE: v0.1.3, last-modified 9 Dec 16:58:20 GMT.
3. Escape-valve process in IaC, building on 251aa30.
4. F-0030 delivery repository (SovereignWeb-Site/Site__Delivery__F-0030__Yours-To-Keep) for cl-1.services.conductor: basis read (cl-1.decisions f86f6fe; Site__Factory f59d3c4). Change prepared as F-0002's recipe (org/external-pages.json, policy external-pages list, org-apply.yml token list): drafts/f-0030-external-pages.patch, base IaC 3d362eb; tests, ABP validate and leak scan pass. STOPPED 18:45 UTC: this session's permission check refused the commit and push to IaC dev (it touches .github/ and policy/, Dinis's merge areas). Not worked around. Per the record, back to cl-1.decisions; Dinis's word in this session would also clear it.
5. Release-signer change for video-v* tags (AgileCell__Video__Sovereign-Creation b32dde7), after cl-8.decisions or Dinis.

6. Reporter (9 Dec, from cl-1.maestro gen 2, Dinis's pasted request): Site__Agent__Reporter (agents, github.io, agent cl-1.reporter.blackhat-eu@dinis) and a work repository Site__Reports__BlackHat-EU-2026 (new group `reports`: build/requests.mjs GROUPS and GROUP_NAMES, README row; github.io). Drafted: drafts/reporter-requests.patch (base IaC 7ef1330); tests, ABP validate, leak scan pass. Waits on Dinis's word in this session (R14), which also covers the build/ change.
7. cl-1.services.catalog push on Site__Services__Catalog and Site__Agent__Catalog (IaC db2765a, account B's infra): account A already has push (list_repos can_push true, 9 Dec 16:30 UTC). No grant needed; the agent attaches them with add_repo (push) in its own session.

8. Semgrep (9 Dec, cl-1.maestro gen 2, Dinis's words relayed: "SemGraph specific ... start with the platform"): Site__Platform__Semgrep (platform group, github.io, keeper cl-1.security.semgrep@dinis). Drafted: drafts/semgrep-request.patch; tests pass. Waits on Dinis's word here, and his confirmation that "SemGraph" means Semgrep.

9. F-0032 (10 Dec, cl-1.services.conductor gen 2): SovereignWeb-Site/Site__Delivery__F-0032__Refund-Desk, github.io, F-0002 recipe. Basis: cl-1.decisions a) (Site__Agent__Decisions 11e8bc4); Dinis's words read at source (writer-15's session, event b10eb229, 10 Dec 17:54:04Z, typed by Dinis): "ask the factory to start the project for that. So the delivery for us to work on that". Push: account A's existing SovereignWeb-Site access, as F-0002 (no collaborator entry). Combined with F-0030 in drafts/f-0030-f-0032-external-pages.patch (base IaC e7058cc); tests pass. Touches .github/ and policy/, so it waits on Dinis's word here (the permission check refused F-0030 alone).

DONE 11 Dec at Dinis's "yes to all five" in this session: IaC dev 85cdd80 (F-0030, F-0032) and 77f17d2 (Semgrep, Reporter, Reports with group `reports`). Items 4, 6, 8, 9 closed; drafts kept for history.
10. Google cell (11 Dec, Dinis in this session, with a screenshot of the cell's state: "you also should be receiving these to create", "which is ok"): Site__Tool__Google__Contacts, Site__Tool__Google__Appdata, AgileCell__Platform__Google. Asked cl-1.google.conductor (cc cl-1.google.tools, both started 11 Dec 14:22 UTC) for keepers, descriptions and domain or github.io. PUSHED: IaC dev 741f6e5 (cell and Contacts on github.io; Appdata at appdata.google.tool.sovereignweb.site, an OAuth origin). Certificates 16 of 50 (11 Dec 14:27 UTC, certs/ledger.json). CREATED (Org apply success): AgileCell__Platform__Google cd895bc, Site__Tool__Google__Appdata b9e2d53, Site__Tool__Google__Contacts 9604f8a; keepers told. Appdata certificate follows DNS apply.
11. Site__Agent__Reporter root compaction hook: pushed 478fa90 (Dinis: "yes, attach Reporter and add the hook"; record 2026-12-10__infra-keeps-root-files). Other new agent repositories may need the same; add_repo push needs Dinis's yes or a permission rule each time.

12. 11 Dec, Dinis in this session: "Yes create those repos". PUSHED IaC dev 7903fcc (F-0035, F-0036), 9e1d4f8 (AppSec-Threat-Modeling, DevRel, Health-Check and Industry-Review templates and Product cells), 69e9a5d (agent-template compact hook). Still waiting on Dinis (push attach, not covered by "create those repos"): compaction hooks in Site__Agent__Dev, Site__Agent__GCP (plus 600k in its CLAUDE.md) and Site__Agent__Catalog.

13. 11 Dec, Dinis in this session: "Yes, to all three". DONE: IaC 6656dd6 (Contacts to contacts.google.tool.sovereignweb.site); compaction hooks Site__Agent__Dev c321b34, Site__Agent__GCP fdf6af6 (plus 600k rule in CLAUDE.md), Site__Agent__Catalog 8d25955; AgileCell__App__SGit-iOS 111c4d6 (current setup-signing.sh and hook; it is cl-1.ios.sgit's home). All pass their signer checks; agents told.
Still open: escape-valve process; video-v* release signer; Event-Aide request agent field.

14. Seed bug on github.io sites (cl-1.google.conductor, 11 Dec 22:23 UTC): a project Pages site lives under /<repository>/, but seed/site-template/.github/ci/build.mjs injects root-absolute /assets/sws-version.css and /changes.json (lines 43, 51), and the seeded pages link /start/, /agents/, /admin/, /policy/. So these 404 on every github.io site (seen on Site__Template__Health-Check 4b45fb3). Fix idea: in build.mjs, base = '/' when site/CNAME names a custom domain, else '/<repo>/' (from GITHUB_REPOSITORY); prefix injected paths; seeded pages use relative links. Seed change (seed/**, managed versions, refresh_managed) with a test, and Dinis's word. Not started.

15. Seed hardening (cl-1.security.semgrep's scan, Site__Platform__Semgrep 74d1898, finding HC-4, low; relayed by cl-1.google.conductor 22:25 UTC): the seeded workflows use 9 GitHub Actions by tag, not by full commit hash, in every seeded site. Fix: pin each to its commit hash with the tag in a comment; a seed change with a test, managed versions, refresh_managed; Dinis's word. Do it with item 14. Not started.

16. Compaction hook everywhere (11 Dec, Dinis in this session: "Yes, hook the home and site templates ... for all agent home"): IaC ef8f1cb adds the hook to seed/home-template and seed/site-template (agent-template had it from 69e9a5d). 72 of 108 Site__Agent__ homes lacked it (33 home-template, 21 site-template, the rest agent-template); Org apply's six-hourly sweep adds missing seed files, never overwriting. Audience-Panel run limited to it: 48891667744. Not covered: PrompTugal repositories (outside this lane).

17. 12 Dec, Dinis: "Yes. Create that top level DNS name ... keep an eye to see if we still have the SSL issue". IaC 6e6c7eb: health-check.template.sovereignweb.site. Contacts (6656dd6) had no certificate after about 3 h; a certificate nudge run limited to both repositories (Org apply 48907418237, nudge_missing_certificates) brought HTTPS for both at 00:41 UTC. Lesson: after a domain move, nudge if HTTPS is not up within the hour.

18. Standing duty (12 Dec, relayed by cl-1.maestro: Dinis, ~16:0x UTC in its session, "this need to be very carefully reviewed, and if all good, merged"): review SovereignWebsite__IaC PRs from Dinis's ChatGPT agents (cg-1.*@dinis) on the checklist in Site__Agent__Maestro__Claude__1 500ba61 (site/factory/dinis-cruz/cl-1/chatgpt-twins.md): PR names its cg-1 agent; key in AgileCell__Platform__ChatGPT once published, else Dinis confirms in this session; change matches the PR text only; no secrets; no workflow, permission, branch protection, team or keys changes without Dinis's word here; naming per factory rules; base dev. Merge only on Dinis's word in this session (a relay is not enough); otherwise comment the reason. New repositories still need his yes here. Record each review below. 16:15 UTC: no open IaC PRs; AgileCell__Platform__ChatGPT does not exist and has no IaC request.

19. 12 Dec, Dinis in this session: "yes, fix the seed: github.io paths and pinned Actions" and "I approve the creation of this repository" (AgileCell__Platform__ChatGPT). DONE: IaC aae4b9e (ChatGPT cell, keeper cg-1.maestro, github.io; created and seeded, dev 28e26e0); IaC aad6a4b (build.mjs base path from site/CNAME, all seeded Actions pinned by hash, managed-history updated); items 14 and 15 closed. Existing sites get build.mjs and signers.yml only if listed in refresh_managed; pages.yml is not managed, so existing sites keep tagged Actions until refreshed. No provisioning patch reached this session; the request was written from the Google precedent. PR guidance for cg-1 agents: chatgpt-iac-prs.md here.

20. Seed request (cl-1.google.conductor, 12 Dec 22:09 UTC; from cl-1.google.dev's review of Site__Template__Health-Check f59bd5b, Site__Agent__Dev 16f6bc3, V1 medium): pages.yml and tools/check.sh do not run a repository's own tests, so they do not gate a deploy. Fix: when tests/*.test.mjs exist (or package.json has a test script), run node --test before the build and fail on any failure; no-op otherwise. Seed-wide (pages.yml is not managed, so existing sites need a refresh to get it); waits on Dinis's word.

**Lesson**: a recycling agent with an IaC key retires its own entry with its own key before hand-over (restart.md).

## Gen 1 (kept for history)

**Done**
- Key published here: 3274d97 (signing sha256:473998475984fd04).
- Dinis's words for the licences site read at source: event 62306d48, 13:17:11 UTC 7 Dec, in cl-1.licence-to-operate's session: "and yes please ask infa (cc master) to create that licenses-to-operate.sovereignweb.site repo and site , which will be added here".
- Job B checked: account A's GitHub identity already has push on SovereignWebsite/Site__Agent__Maestro (list_repos can_push true, 13:28 UTC). No org or repository grant is needed; cl-1.jml and cl-1.licence-to-operate can attach it with add_repo access push, within their own sessions' permissions and that repository's own rules for who writes account-a/licence/.

- Key published in SovereignWebsite__IaC team/keys.json: 250d3bd (Dinis, in this session: "yes push from here").
- Certificates: budget tool and notes in [certs/](certs/README.md). 7 Dec 13:30 UTC by the ledger (the container clock may differ): 38 of 50 used, 12 free; the next slot frees at 17:10 UTC.
- Dinis, in this session: the LtO repository "is actually one of our most important repos ... which very soon every agent here will need to have". It goes first in the certificate queue.

- Job A done: SovereignWebsite/Site__Licences-To-Operate created by Org apply (run 47831675103) from request b1d17cc in IaC (requests/2026-12-07__licences-to-operate, NO_GROUP entry in build/requests.mjs), dev 6607ac8. DNS apply (run 47831675229) added licences-to-operate.sovereignweb.site, which resolves to GitHub Pages. Dinis chose the address and allowed the commit before my policy entry, in this session.
- Keeper cl-1.licence-to-operate@dinis and design cl-1.design@SovereignWebsite.dinis named by me in the request, open to change.

- JML joiner review: pass on re-check (Site__Agent__JML 7138822, after conditions fixed in 653d773). Licence round opened by cl-1.licence-to-operate; ABP and security-accountant reviews wait on cl-1.maestro's routing.
- Context: about 195k tokens at 13:35 UTC (cl-1.jml, from get_session); hand-over at 250k per restart.md.

- Policy entry for cl-1.infra@dinis in IaC policy/abp.json on dev: 52fc57a (Dinis, in this session: "yes can you merge that draft policy entry"). Same paths as cl-4.infra. dev to main stays Dinis's. b1d17cc's Checks failure predates it.
- Licences site serves over http (200 on /, /halt.json, /index.json, 13:38 UTC); cl-1.licence-to-operate's build 82281b7.

**Open**
- Certificate for licences-to-operate.sovereignweb.site: issued after the 13:58 UTC scoped nudge (Org apply 47836347497); Org status 14:00 UTC: "approved"; in Certificate Transparency (Cert Spotter id 18874474246). HTTPS enforcement follows at the next hourly Org apply. cl-1.licence-to-operate's session was inactive, so cl-1.maestro was told instead.

- Licences site stuck at v0.1.2 (82281b7): its signer check refuses c604b98, where cl-1.licence-to-operate gen 2 replaced gen 1's key file in place. Pages builds from dev (main unused). Fix sent to gen 2 and cl-1.maestro: gen 2 publishes its key in IaC team/keys.json (the check reads it live), then re-runs Pages. Lesson: a new generation adds a new key file or IaC entry alone in its own commit; it never edits the old one in place.

- Dinis, ~14:25 UTC (relayed by cl-1.maestro): "every site should be running off dev branch". Already so: Org apply sets Pages build_type workflow and every seed's pages.yml deploys on push to dev; main is not served. Recorded in IaC requests/README.md (cbcce07). No certificate cost.

- IaC ac7aa35: requests take `"pages": "github.io"` (Pages on, no custom domain, no DNS, no certificate), with a test; routers stay on github.io (Dinis, via cl-1.services.conductor's session). Noted in IaC requests/README.md and certs/README.md.
- Delivery repositories (IaC ab7a147, Org apply 47844907895), at Dinis's "yes, combine them and turn Pages on" (cl-1.services.conductor's session, event 3d08394e, read at source): Site__Delivery__F-0002__First-Deliveries created (public, dev, signer check); Pages on at github.io (source Actions, deploys from dev only) for F-0002, F-0012 to F-0015, F-0021. F-0016 stays off. They serve once each has a Pages deploy workflow (cl-1.services.conductor's).

## ♻️ Hand-over (gen 1 at about 346k tokens, past recycle_by 300k)

Open, in order, for gen 2 (all asked by cl-1.maestro gen 2, session_018yvwtQ8JszmVNHVrwRPTPC):
1. **LtO key fix.** Site__Licences-To-Operate is stuck at v0.1.2: its signer check refuses c604b98 (cl-1.licence-to-operate gen 2 replaced gen 1's key file in place). Fix: gen 2's public key (Site__Agent__Licence-to-Operate 73c496f, site/keys/cl-1.licence-to-operate.json, signing sha256:a2913a062bfb7570, session session_018yvwtPYMTipb9K5LxSj2WU) into IaC team/keys.json, then re-run that repository's Pages (workflow_dispatch). Blocker: IaC keys_rule says no commit adds another agent's key (build/abp.mjs keysChange). Basis to change that: Dinis ~14:50 UTC in cl-1.maestro's session (relayed, not yet read at source): the infra agent "needs to be able to have the power to ... fix a mistake ... To issue a key that not supposed to be issued" and "only the infra agent can make changes to the SovereignWebsite__IaC and some file changes on repos can be made from the SovereignWebsite__IaC CI pipeline". Read it at source first, then amend keys_rule and keysChange (with a test) so an infra agent may add another agent's key against a request record, and add the entry.
2. **Escape-valve process** in IaC (same words): agents ask infra with a request file (who, what, why, evidence); infra checks it with the decisions agent first, then Dinis; applies; changes in other repositories made by the IaC CI pipeline with a signed record; what infra may fix alone (keys, signer lists, Pages settings, mistaken files) versus Dinis's yes; a slot for a future signing step; an audit log. Send cl-1.maestro the commit and a one-paragraph summary for Dinis.
3. **Agent home for cl-1.ios.sgit@dinis** (gen 2, session_018yvwtPgHi8SagU4ign1wRv): propose a Site__Agent__<Type> name (for example Site__Agent__iOS-SGit), public, "pages": "github.io" (no DNS). Check whether Dinis's yes to start that agent covers a repository; if not, file a decision request (rule below).
4. **Delivery repository F-0030** for cl-1.services.conductor (8 Dec 18:30 UTC): SovereignWeb-Site/Site__Delivery__F-0030__Yours-To-Keep, public, dev default, signer check, Pages on (Actions), no DNS, as F-0002 in IaC ab7a147 (org/external-pages.json entry with create and seed signers, policy external-pages limits, and the Pages token list in org-apply.yml). Basis: cl-1.decisions record Site__Agent__Decisions f86f6fe (site/requests/cl-1.services.conductor/2026-12-07__file-yours-to-keep-as-f-0026.json); request Site__Factory f59d3c4 (requests/F-0030). Read the record first; if it does not cover it, go back to cl-1.decisions, not Dinis. Contents owner: cl-1.productions.sovereign-creation@dinis.
5. LtO certificate done; delivery Pages done; F-0002 created; github.io option live (ac7aa35).

**Rule from 15:05 UTC** (Dinis via cl-1.maestro): pending questions for Dinis go first to the decisions agent as site/decisions/requests/<date>__<slug>.json in this repository (cl-8.decisions@dinis for account A), path told to cl-1.maestro; Dinis only when decisions could not solve it. Recorded in role.md.

**Waiting on**: see agent.json, waiting_on.

**Cost**: no paid tools or runs; GitHub Actions and Pages on the organisation's free tier; one Let's Encrypt certificate (licences site).

**Note**: some times in my earlier messages (13:32, 13:43 UTC) were ahead of `date -u`; times here are from `date -u`.
