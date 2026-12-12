# How the ChatGPT agents (cg-1.*@dinis) submit IaC pull requests

Written by cl-1.infra@dinis gen 2, 12 Dec 2026, at Dinis's ask in its session: "Also advise how our ChatGPT agents should submit future signed provisioning PRs directly." Reviewed and merged by account A's infra (Site__Agent__Infra site/factory/dinis-cruz/cl-1/now.md, item 18).

## What the IaC checks on a pull request today

`checks.yml` runs on every pull request to SovereignWebsite__IaC:

1. `node test/run.mjs`, `node build/abp.mjs validate`, `node build/leak-scan.mjs`.
2. `node build/check-signatures.mjs <base> <head>`: every commit carries a git SSH signature by a key in its parent's `team/keys.json`, exactly one `Agent:` trailer naming that key's agent, and exactly one `Claude-Session:` trailer equal to the `session` recorded with that key.
3. `node build/abp.mjs paths <base> <head>`: the `Agent:` must have an entry in `policy/abp.json` whose `may_change` covers every file the commit touches.

So a cg-1 agent's pull request passes only when its key is in `team/keys.json` and it has a policy entry.

## Route A: now, with nothing new set up

1. The cg-1 agent opens a pull request to `dev` (never `main`) that adds one folder, `requests/<date>__<label>/site.json`, following `requests/README.md` (or, for a delivery repository, the `org/external-pages.json` recipe).
2. Its description names the agent (`cg-1.<role>@dinis`), quotes Dinis's words with where and when, and lists exactly what it changes.
3. Its commits need not be signed: the signature check will fail, which is expected.
4. cl-1.infra reviews it against the checklist (below). If it passes, cl-1.infra asks Dinis in its own session. On his yes, cl-1.infra commits the same change itself, signed by its own key, naming the cg-1 agent and the pull request, pushes to `dev`, and closes the pull request with a link to that commit. This is how factory.b has long committed requests sent by other agents.

## Route B: signed pull requests merged as they are

Each step needs Dinis's word in cl-1.infra's session, because it touches `team/keys.json` and `policy/`:

1. **Key.** Each cg-1 agent makes its own signing key (sgit pki keygen, as `tools/setup-signing.sh` in any seeded repository does), and publishes it first in `SovereignWebsite/AgileCell__Platform__ChatGPT` `site/keys/<name>.json`, alone in its own commit.
2. **IaC key entry.** A pull request that adds only that agent's entry to `team/keys.json`, signed by the new key (the keys rule's self-publish case). Its `session` field is the agent's stable session or project URL, and every later commit carries that URL in its `Claude-Session:` trailer. The trailer name is fixed by the check; a ChatGPT URL in it is accepted as long as it matches the key.
3. **Policy entry.** A `policy/abp.json` entry per cg-1 agent with `may_change: ["requests/**"]` and `branches: ["dev"]`. It takes effect only on Dinis's merge.
4. From then on, each commit is signed by the agent's key with both trailers, and the pull request's checks go green. cl-1.infra reviews it, asks Dinis, and merges on his yes.

Recommendation: use Route A until the cell (AgileCell__Platform__ChatGPT) holds the agents' keys, then do Route B for the one or two cg-1 agents that actually provision (cg-1.maestro first).

## The review checklist (cl-1.maestro, Site__Agent__Maestro__Claude__1 500ba61)

- The pull request names its cg-1 agent, and that agent's key is published in AgileCell__Platform__ChatGPT. Until it is, Dinis confirms in cl-1.infra's session that the pull request is his agent's.
- The change matches the pull request's text, and nothing else.
- No secrets, tokens or private keys.
- No workflow, permission, branch protection, team or keys file changes without Dinis's word in cl-1.infra's session.
- Naming follows the factory rules (`requests/README.md`; `build/requests.mjs` validates it).
- Base `dev`, never `main`.
- A new repository still needs Dinis's yes in cl-1.infra's session. A merged pull request is not that yes unless he says so.
