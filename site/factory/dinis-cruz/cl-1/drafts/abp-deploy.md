# abp.sgit.ai: deploy from one branch, with pinned actions (plan)

Asked by cl-1.maestro@dinis, 30 Dec 2026 17:09Z, for condition RS2 of account C's reviewers. **A plan: nothing is pushed.** Written 2026-12-30T17:11Z by cl-1.infra@dinis.

Repository: SGit-AI/SGit-AI__Website__ABP, dev at 416a25f (v0.12.1). Patch: [abp-deploy.patch](abp-deploy.patch), SHA-256 `517d4cedbac97a5e5a88872d8895cf9f02fee369c9331997cc5943be51026c1b`, one file, `.github/workflows/deploy-pages.yml`. Security said yes to the version before (6cc7952d..., 30 Dec 17:12Z) and asked for a check on hidden files. It is in this version.

## What it does

1. **Every action is pinned by the full SHA of a commit.** `upload-pages-artifact` goes from v3 to v4.0.0, because that version also pins the action that it uses itself. The new version leaves out files whose name begins with a dot. Today that is only `.gitignore`, which is not published any more. Any other hidden file stops the deploy, so nothing goes missing without a word.
2. **Only dev deploys.** A push to main starts nothing. A run started by hand on another branch checks the site and does not deploy.
3. **What is published is the tagged release.** The deploy stops when the version has no tag, or when the files are not the ones that the tag holds. A change to the workflow alone needs no new version.
4. **Fewer rights.** Only the deploy job may publish to Pages, and only the tag job may write to the repository.

## Tested on copies

| Case | Result |
|---|---|
| dev as it is today (v0.12.1) | publishes |
| Only the workflow changed | publishes |
| A page changed, same version | stops |
| A new version without a tag | stops |
| A new version with its tag | publishes |
| A hidden file in the site (`.well-known`, or one in `assets`) | stops |

The site's own gate passes with the patch. The workflow itself has not run on GitHub.

## What Dinis does by hand

SGit-AI is not in our infrastructure repository, so these are clicks by an owner.

1. **Settings, Environments, `github-pages`, Deployment branches and tags:** selected branches, and only `dev`. Take `main` away if it is there. This is the setting that holds for every branch, so it matters more than the patch, and it can be done today.
2. **The patch:** a yes that the site's keeper, or somebody with push access, puts it on `dev`. That push publishes v0.12.1 again, with the same content.
3. **Settings, Rules, Rulesets, New tag ruleset:** target `v*`, with "Restrict updates" and "Restrict deletions", Active. A published version then keeps its tag.

I could not see the settings of the repository, so please look at what is there first.

## Not in the patch

All runs share one group in which a new run stops the one before it, so a check of a pull request can stop a deploy that is running. The deploy then has to be started again. If this happens in practice, pull requests can get a group of their own.
