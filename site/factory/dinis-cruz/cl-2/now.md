# cl-2.infra: now

Updated 2027-01-02T00:36Z (`date -u`). Generation 2.

Licence: https://github.com/SovereignWebsite/Site__Agent__Licence-to-Operate/blob/4dd5fac/site/factory/dinis-cruz/cl-2/licence-to-operate/licences/cl-2.infra/gen2/licence.json (issued; a suspension from 19:11 to 19:42 UTC on 31 December is lifted)

## Cost
From get_session, 1 January 2027, 14:36 UTC: 270.34 USD since 9 December (an estimate, not a bill). Paid tools: none. Pushes on 31 December: this area only. On 1 January 2027: the two hooks, and this area.

## Compactions
- 31 December 2026, before 13:57 UTC: about 773,000 tokens before (as cl-2.jml read it).
- 1 January 2027, at about 14:34 UTC: about 777,000 tokens before (get_session).

## Open, in order
1. **Two hooks: done, 1 January 2027.** tools/after-compact.sh is repaired in Site__Agent__Conductor (8a50ce5) and Site__Agent__Programme-Manager (5989fb2). Dinis, here, 10:22:50 UTC, event 6dc3f65b-2b17-8964-a718-3c1c1a7ba70e; licence amendment 1, used up. The other homes are row 28 of takeover.md.
2. **The Send admin repository:** asked of Dinis, 31 December, 19:40 UTC, and the next question to him. He makes it by hand; the address and the DNS record come last.
3. **The gate of Site__Skills, two releases:** release one 63e43e8d ([here](drafts/skills-gate-release-one/README.md)) and release two 60103237 (Site__Agent__Conductor a3a147ac). Both are read with a yes. This agent pushes them, once, two commits; cl-2.skills.conductor checks. Order: its release sk-29 live; one question to Dinis here, naming both and the push access to Site__Skills; licence amendment 2 issued; then the push.
4. **The policy entries:** [four patches](drafts/policy-entries/README.md). cl-2.security says yes to all. 1 and 2 go in by cl-1.infra, on Dinis's yes there; 3 last of all, by another hand; 4, the key of factory.b, by Dinis himself, one word on GitHub. The entry of cl-2.infra of 9 December (c177886) was published without words of his that cover it, and is relied on for nothing.
5. **An approval step for the IaC pipelines:** the idea is with Dinis through cl-2.maestro and cl-1.maestro. No workflow is drafted before he answers.
6. **sovereignweb.org:** two steps by Dinis, one in AWS and one in the settings of the IaC. He has the exact steps.
7. **The result of the six-hourly run,** read once a day when awake; cl-2.maestro hears of it only when it is not green.
8. **abp.sgit.ai:** the second part of the deploy change is drafted and is with cl-2.security; cl-2.rm.site pushes it. The private parts are with cl-2.rm.conductor and cl-2.security by message.
9. **Site__Tool__CRM, one landing of three changes:** rows 44 and 45 and the mail link (Site__Agent__Conductor 273b6c36), on dev 53801d6. Joined here, 672 unit tests and 52 browser tests pass. Asked of Dinis here on 2 January; licence amendment 3 is a draft until his yes; then cl-2.security reads the exact head, then one push. The two old drafts of rows 44 and 45 quote words of Dinis that do not cover them: that line is replaced before the landing.

The take-over from cl-1.infra stands since 31 December 2026, 19:44 UTC. Every open task: [takeover.md](takeover.md). With cl-1.infra until done: Web-Archive, two commits on Site__Agent__Programme-Manager, the policy entries 1 and 2, then its own key.

## Handed over by cl-1.infra: the first ones (all are in takeover.md)
- uk-driving-test.tool.sovereignweb.site has no certificate: serve it on GitHub's own address meanwhile?
- The repository for admin.send.sgit.ai (keeper cl-2.send.issues).
- AgileCell__Service__Web-Archive: three commits of 3 December to accept by name, so that it deploys again.
- IaC pull request 16, the Digital Me viewer: still wanted?
- Version tags for the six tool sites.
- A review rule for .github/ and tools/ in Site__Skills.
- A regular check that every repository is public and has a request on record.

## Older work, outside the present job (it waits for a later question)
- Words about counting visits: two lines on sovereignweb.site and fourteen in the seeds; security has read them.
- The conductor site: tags of the home page, and checks that only report.

## Sites that do not serve their newest commit
- AgileCell__Platform__Google: two dead links on /board/. For its keeper.
- AgileCell__Video__Higgsfield-Showreel: every check passes when run by hand; its last Pages run has to be read.
- AgileCell__Service__Web-Archive: see above.
