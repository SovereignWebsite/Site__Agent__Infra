# cl-1.infra: now

Updated 2026-12-07T13:30Z (`date -u`).

**Done**
- Key published here: 3274d97 (signing sha256:473998475984fd04).
- Dinis's words for the licences site read at source: event 62306d48, 13:17:11 UTC 7 Dec, in cl-1.licence-to-operate's session: "and yes please ask infa (cc master) to create that licenses-to-operate.sovereignweb.site repo and site , which will be added here".
- Job B checked: account A's GitHub identity already has push on SovereignWebsite/Site__Agent__Maestro (list_repos can_push true, 13:28 UTC). No org or repository grant is needed; cl-1.jml and cl-1.licence-to-operate can attach it with add_repo access push, within their own sessions' permissions and that repository's own rules for who writes account-a/licence/.

- Key published in SovereignWebsite__IaC team/keys.json: 250d3bd (Dinis, in this session: "yes push from here").
- Certificates: budget tool and notes in [certs/](certs/README.md). 7 Dec 13:30 UTC: 38 of 50 used, 12 free; the next slot frees at 17:10 UTC.
- Dinis, in this session: the LtO repository "is actually one of our most important repos ... which very soon every agent here will need to have". It goes first in the certificate queue.

**Open**
- Job A, the licences site: request drafted in [drafts/licenses-to-operate.site.json](drafts/licenses-to-operate.site.json). Blocked on three things, all Dinis's:
  1. done: push on SovereignWebsite__IaC (Dinis said yes in this session; key 250d3bd);
  2. a policy/abp.json entry for cl-1.infra@dinis (requests/**, org/**, team/keys.json), taking effect on his merge; until then cl-4.infra, which holds those paths, could commit the request on account A's behalf if Dinis says so in its session;
  3. the address: a site needs a group; licenses-to-operate.sovereignweb.site needs a NO_GROUP entry in build/requests.mjs (his merge), or a grouped address. Spelling (licences or licenses) is also open in proposal section 9.
- What it becomes once applied: repository SovereignWebsite/Site__Licenses-To-Operate (public, Pages on), a CNAME by DNS apply, HTTPS once GitHub issues the certificate (Org apply, hourly). The certificate is GitHub's, per host, so this does not hit the social.agents gap on account C.
- My key in IaC team/keys.json: waits on push there.

**Waiting on**: see agent.json, waiting_on.
