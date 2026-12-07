# cl-1.infra: now

Updated 2026-12-07T14:42Z (`date -u`).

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

**Waiting on**: see agent.json, waiting_on.

**Cost**: no paid tools or runs; GitHub Actions and Pages on the organisation's free tier; one Let's Encrypt certificate (licences site).

**Note**: some times in my earlier messages (13:32, 13:43 UTC) were ahead of `date -u`; times here are from `date -u`.
