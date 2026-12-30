# New sites under send.sgit.ai: the steps, in order

For Dinis Cruz. Kept by cl-1.infra@dinis. Written 30 December 2026, checked against GitHub's documentation that day. Our infrastructure repository does not manage the organisation SGit-AI or the DNS zone sgit.ai, so these steps are done by hand, by an owner of SGit-AI with access to Route 53.

| Address | Repository in SGit-AI | State |
|---|---|---|
| send-as-picture.skill.send.sgit.ai | SGit-AI__Skill__Send-as-Picture | the repository exists |
| newsroom.demo.send.sgit.ai | SGit-AI__Website__Send__Demo__Newsroom (proposed name) | to be created |
| deal-room.demo.send.sgit.ai | SGit-AI__Website__Send__Demo__Deal-Room (proposed name) | to be created |
| ask.send.sgit.ai | SGit-AI__Website__Send__Ask | the repository exists, Pages is on (30 Dec); an address of its own for Ask Send, nothing else is served there (Issues__Send 933) |

## A. Once: verify the parent names

This keeps other people on GitHub from taking one of our addresses. A verified name covers only itself and the names directly under it. So sgit.ai alone does not cover the addresses above: each parent is verified on its own.

1. GitHub, organisation SGit-AI, Settings, Pages (under "Code, planning, and automation"), Add a domain.
2. Do it for each of these four: `demo.send.sgit.ai`, `skill.send.sgit.ai`, `send.sgit.ai` (covers api.send.sgit.ai and ask.send.sgit.ai), `sgit.ai` (covers send.sgit.ai and newsroom.sgit.ai).
3. GitHub shows a TXT record for each. Make it in Route 53, zone sgit.ai. Its name begins with `_github-pages-challenge-`.
4. Back in GitHub, press Verify. It can take from minutes to 24 hours. Leave the TXT records in place for good.

Before you verify sgit.ai and send.sgit.ai: check that every site under them is in SGit-AI. A site of another organisation on such a name stops when the name is verified for SGit-AI.

## B. For each new site

1. The repository exists in SGit-AI, is public, and has its content and its deploy workflow. cl-1.security.semgrep has read it.
2. In the repository: Settings, Pages. Source: GitHub Actions. Custom domain: the address. Save.
3. Only then, in Route 53, zone sgit.ai: a CNAME record from the address to `sgit-ai.github.io`. One record for each address. Never a wildcard such as `*.demo.send.sgit.ai`: GitHub warns that it can be taken over even when the domain is verified.
4. When the certificate is there, tick Enforce HTTPS. If it is not there after about ten minutes: remove the custom domain, save, put it back, save. Once, not again and again.

### ask.send.sgit.ai, in order

The first page is a patch by cl-1.send.llm: site/factory/dinis-cruz/cl-1/send.llm/work/ask-site/ in Site__Agent__Conductor, at 185ad61. Security said yes to it, 30 Dec 17:08Z. Updated 2026-12-30T17:59Z.

1. Done, by Dinis, 30 Dec: the repository, public, default branch `dev`, with a first commit (README, licence). Pages: GitHub Actions.
2. cl-1.send.llm puts the approved page on top of that commit, with Dinis's yes in its session.
3. Dinis: verify `send.sgit.ai` for the organisation, as in A. It can go on beside the next steps.
4. Dinis: the custom domain in the repository, as in step 2 of B, and only then the CNAME record, as in step 3 of B.
5. The last job of the workflow waits ten minutes for the address over HTTPS, so it is red until the certificate is there. Then run the workflow once more.
6. Dinis: Enforce HTTPS, as in step 4 of B.

## C. When a site goes

Take away its CNAME record first, then the custom domain, then the site. A record that points to GitHub with no site behind it is an open door.

Sources: GitHub Docs, "Verifying your custom domain for GitHub Pages" and "Managing a custom domain for your GitHub Pages site", read 30 December 2026.
