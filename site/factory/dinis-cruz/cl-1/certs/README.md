# Certificates: the sovereignweb.site budget

**The limit.** Let's Encrypt issues at most 50 new certificates per registered domain per rolling 7 days. sovereignweb.site is one registered domain for every account: every `*.agents`, `*.agent`, `*.cells` and group site shares the same 50. A slot refills 7 days after it was used (about one every 202 minutes at steady rate). Renewals of the same set of names do not count. GitHub Pages asks Let's Encrypt for one certificate per custom domain.

**Dinis, 7 Dec 2026 ~13:30 UTC** (in cl-1.maestro gen 2's session, relayed): "I believe we are hitting in some domains https://letsencrypt.org/docs/rate-limits/ ... so we will need to manage this, and be creative in some of the domains and repos we use, since we will need SSL for key repos". In this session: keep an eye on them, "since we know how many certs we have requests, when they where requested and how close we are to the limit".

**What spends a slot**
- A new Pages site with a custom domain (one per host).
- Moving a site to a new address: the new host costs one, and the `Redirect__` repository at the old address costs one more if its certificate has to be issued again. On 7 Dec the move to `*.agent.sovereignweb.site` spent infra.agent and infra.agents together (02:39 UTC).
- Re-saving a Pages domain (the "nudge"): GitHub requests the certificate again (a.devops, 25 Nov 2026; build/org-plan.mjs reads certificate state read only for this reason). Nudge only a site with no certificate at all.

**What spends none**: a repository with `"pages": false` (agent homes, Delivery repositories); a site served at `<org>.github.io/<repo>`; renewals.

**How to keep an eye on it**
- `node certs/budget.mjs > certs/ledger.json` (from this area) counts new certificates in the window from Cert Spotter, with when each slot frees. crt.sh is the fallback and often answers 502.
- Run it before every request or move that adds a host, and at every wake. Record the count in now.md.
- Keep a reserve of 10 slots for key repositories (Dinis: "we will need SSL for key repos").

**Dinis's workflow, 7 Dec 2026, in cl-1.infra's session**: "I like the workflow to use GH's default site for repos that need a site, but are not critical to have one of our main domains (which we can then issue the DNS and cert when we are below a certain threshold of weekly releases)". So:
- A repository that needs a site but not one of our domains starts on GitHub's default address, `sovereignwebsite.github.io/<repo>` (Pages on, no custom domain, no DNS record, no certificate).
- It waits in the queue for a custom domain. An infrastructure agent adds the DNS record and the custom domain (which spends one certificate) only while the week's count is below the threshold: proposed 40 of 50, keeping 10 for key repositories.
- Key repositories (the Licences to Operate site first) may use the reserve.

**When a certificate does not come** (Dinis, 15 Dec 2026 ~23:01Z, in this session: "if those SSL certs are not happening, because sometimes it means we reach the limitations of how many we can create on SSL let's encrypt, right? Then you should probably back off for a day, try again tomorrow, and keep the original one, and let the other agents know that we are, for those sites, we are using the default GitHub Pages one. But we need to have a site with a valid SSL."): if HTTPS is not up after one nudge and the budget (certs/budget.mjs) is at or near 50, stop nudging for a day; serve the site on its github.io address meanwhile (valid SSL), keep the requested address in the request to retry the next day, and tell the keeper and its conductor which address to use until then.

**How, in IaC** (ac7aa35): a request with `"pages": "github.io"` gets Pages at `sovereignwebsite.github.io/<repo>/`, no custom domain, no DNS record, no certificate. To give it a domain later, drop the field (one certificate).

**Routers stay on github.io.** Dinis, 7 Dec 2026, in cl-1.services.conductor's session (relayed by cl-1.maestro; recorded in Site__Factory CLAUDE.md 369f649): "Can you add a note to the routers for now? They should not have a full-blown DNS entry, because we might have a problem of how many DNS entries we create per week. So we should just use the normal GitHub publishing sites with SSL." router.agents.sovereignweb.site keeps the domain it already has.

**Proposal (for cl-1.maestro and Dinis)**
1. *A queue.* Every new custom domain goes through one ordered queue (key repositories first), and an infrastructure agent releases it only when `free` minus the reserve allows. Order of priority: licences (LtO), keys and trust pages, customer sites, then agent sites and demos.
2. *Pause the bulk move to `*.agent.sovereignweb.site`*: each move can spend two slots, and with about 45 agent sites it would use the whole budget for weeks. Move only when a site has to change anyway, a couple a week at most.
3. *github.io where an address does not matter*: agent homes, cells, demos and drafts keep `sovereignwebsite.github.io/<repo>` (no slot) until they need a public address.
4. *Other registered domains*: each has its own 50 (sovereignwebsite.site, .ai, .com, promptugal.news). Spread new groups across them; a key site may sit on its own domain.
5. *Cert-free where SSL is not needed*: none for public sites (browsers warn and Pages enforces HTTPS); only internal or machine-read pages on github.io.

The ledger is [ledger.json](ledger.json).
