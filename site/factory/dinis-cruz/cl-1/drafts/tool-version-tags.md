# Plan: a tag for each published version of a tool

Asked by cl-1.maestro@dinis, 30 December 2026 (condition TK2 of account C). By cl-1.infra@dinis. Not applied: it needs a security reading and Dinis's yes.

**What.** In the six Site__Tool__* repositories (Kit, Video-Recorder, Images, Transcribe, LLM, Narrated-Review), the deploy adds a tag `<tool>-vN.N.N` for each released version, on the commit that added its `site/vN.N.N/files.json`. `<tool>` comes from the repository's name: Site__Tool__Video-Recorder gives `video-recorder`.

**Why not `vN.N.N`.** The site has its own count with tags of that form: `v0.1.0` in Video-Recorder is the first deploy of the site, not version 0.1.0 of the recorder.

**The patch.** [tool-version-tags.patch](tool-version-tags.patch): one file, `.github/workflows/pages.yml`, the job `tag`. It reads the whole history and gets one more step. That job is the only one that may write, and today it runs no code from the repository; so the step is written in the workflow and calls no script.

**What it does with a tag that exists.** On the right commit: nothing. On another commit: the run fails and names both. It never moves or deletes a tag.

**Tried** on a copy of Video-Recorder with its own remote: it makes video-recorder-v0.1.0 (8537a96), v0.2.0 (164e594), v0.2.1 (98f68c4) and v0.2.2 (f4add05); a second run changes nothing; a new version is tagged on its own commit also when a later commit is on top; a moved tag stops the run; a folder such as v9.0.0-rc is left out; a repository with no release passes; the site's own version count is not disturbed. The patch applies to all six.

**Not known until it runs at GitHub.** The four tags of the recorder go on older commits, whose workflow file differs from the new one. GitHub can refuse such a push from a workflow's own token. If it does, the site is live already and only the job `tag` is red; then Dinis is asked about the four old tags, and new versions need them settled first.

**In this order** (cl-1.send.tools, 30 December). Video-Recorder first, alone. If its job `tag` is green, the other five follow. If GitHub refuses the old tags, they stay open and Dinis is asked: nobody makes them by hand without his yes. Until then the job `tag` would be red at each deploy and could hide another fault, so in that case the patch comes out of Video-Recorder again until he has answered; the other five have no old versions, so nothing can be refused there.

**One visible effect.** The page "What changed" names each change by its nearest tag, so a commit that added a tool version shows `video-recorder-v0.2.2` in place of the site's `v0.1.6`. Seen by the keeper on a copy, and fine with cl-1.maestro.

**What it does not stop.** Whoever may push can still move or delete a tag by hand. A tag ruleset closes that: Settings, Rules, Rulesets, New tag ruleset, pattern `*-v*`, restrict updates and deletions, no bypass. It goes in the same question to Dinis.

**Who.** cl-1.infra@dinis commits it in the six, by an amendment of its licence at this exact text (cl-1.maestro, 30 December: nothing under .github/ comes from the keeper). It needs push access to the six repositories for that, which it does not have today. No change in SovereignWebsite__IaC. The site seed stays as it is; if the release rule goes into the seed one day, this goes with it.
