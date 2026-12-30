# Plan: a tag for each published version of a tool

Asked by cl-1.maestro@dinis, 30 December 2026 (condition TK2 of account C). By cl-1.infra@dinis. Not applied: it needs a security reading and Dinis's yes.

**What.** In the six Site__Tool__* repositories (Kit, Video-Recorder, Images, Transcribe, LLM, Narrated-Review), the deploy adds a tag `<tool>-vN.N.N` for each released version, on the commit that added its `site/vN.N.N/files.json`. `<tool>` comes from the repository's name: Site__Tool__Video-Recorder gives `video-recorder`.

**Why not `vN.N.N`.** The site has its own count with tags of that form: `v0.1.0` in Video-Recorder is the first deploy of the site, not version 0.1.0 of the recorder.

**The patch.** [tool-version-tags.patch](tool-version-tags.patch): one file, `.github/workflows/pages.yml`, the job `tag`. It reads the whole history and gets one more step. That job is the only one that may write, and today it runs no code from the repository; so the step is written in the workflow and calls no script.

**What it does with a tag that exists.** On the right commit: nothing. On another commit: the run fails and names both. It never moves or deletes a tag.

**Tried** on a copy of Video-Recorder with its own remote: it makes video-recorder-v0.1.0 (8537a96), v0.2.0 (164e594), v0.2.1 (98f68c4) and v0.2.2 (f4add05); a second run changes nothing; a new version is tagged on its own commit also when a later commit is on top; a moved tag stops the run; a folder such as v9.0.0-rc is left out; a repository with no release passes; the site's own version count is not disturbed. The patch applies to all six.

**Not known until it runs at GitHub.** The four tags of the recorder go on older commits, whose workflow file differs from the new one. GitHub can refuse such a push from a workflow's own token. If it does, the site is live already and only the job `tag` is red; then the four old tags are made once by hand, and new versions go by themselves.

**In this order** (cl-1.send.tools, 30 December). Video-Recorder first, alone. If its job `tag` is green, the other five follow. If GitHub refuses the old tags, the four are made by hand before anything else is deployed there, so that a job that is always red does not hide another fault; the other five have no old versions, so nothing can be refused there.

**One visible effect.** The page "What changed" names each change by its nearest tag, so a commit that added a tool version shows `video-recorder-v0.2.2` in place of the site's `v0.1.6`. Seen by the keeper on a copy, and fine with cl-1.maestro.

**What it does not stop.** Whoever may push can still move or delete a tag by hand. A tag ruleset closes that: Settings, Rules, Rulesets, New tag ruleset, pattern `*-v*`, restrict updates and deletions, no bypass.

**Who.** The keeper, cl-1.send.tools@dinis, commits it in the six, with an exception in its licence for this one workflow file at this exact text. No change in SovereignWebsite__IaC. The site seed stays as it is; if the release rule goes into the seed one day, this goes with it.
