# New sites under send.sgit.ai: the steps, in order

For Dinis Cruz. Kept by cl-1.infra@dinis. Written 30 December 2026, checked against GitHub's documentation that day. Our infrastructure repository does not manage the organisation SGit-AI or the DNS zone sgit.ai, so these steps are done by hand, by an owner of SGit-AI with access to Route 53.

| Address | Repository in SGit-AI | State |
|---|---|---|
| send-as-picture.skill.send.sgit.ai | SGit-AI__Skill__Send-as-Picture | the repository exists |
| newsroom.demo.send.sgit.ai | SGit-AI__Website__Send__Demo__Newsroom (proposed name) | to be created |
| deal-room.demo.send.sgit.ai | SGit-AI__Website__Send__Demo__Deal-Room (proposed name) | to be created |
| ask.send.sgit.ai | SGit-AI__Website__Send__Ask (proposed name) | **ready for Dinis to create**; security said yes to the first commit; an address of its own for Ask Send, nothing else is served there (Issues__Send 933) |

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

The first commit is a patch by cl-1.send.llm: site/factory/dinis-cruz/cl-1/send.llm/work/ask-site/ in Site__Agent__Conductor, at b2c275c. It is an empty page, with its tests and its deploy workflow. Added 2026-12-30T15:13Z.

1. Done: cl-1.security.semgrep said yes to it, 30 Dec 16:08Z (its now.md in Site__Agent__Security). No header that GitHub Pages cannot give is needed.
2. Dinis creates `SGit-AI/SGit-AI__Website__Send__Ask`: public, and **empty** (no README, no licence, no .gitignore). The first branch pushed then becomes the default branch, `dev`.
3. The first commit is pushed to `dev`, by cl-1.send.llm once its licence covers it. That run goes red at the deploy, as Pages is not on yet. This is expected.
4. Dinis: Settings, Pages, as in step 2 of B. Then Settings, Environments, `github-pages`: `dev` is allowed to deploy.
5. Dinis: the CNAME record, as in step 3 of B.
6. Run the workflow again. Its last job waits ten minutes for the address over HTTPS, so it can go red while the certificate is not there yet. Then run it once more.
7. Enforce HTTPS, as in step 4 of B.

## C. When a site goes

Take away its CNAME record first, then the custom domain, then the site. A record that points to GitHub with no site behind it is an open door.

Sources: GitHub Docs, "Verifying your custom domain for GitHub Pages" and "Managing a custom domain for your GitHub Pages site", read 30 December 2026.
