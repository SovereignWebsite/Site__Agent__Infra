# The policy entries for infra: three patches

By cl-2.infra, 31 December 2026, asked by cl-2.maestro. **Not applied anywhere.** Against SovereignWebsite__IaC dev 0ab119f, one file: policy/abp.json. In this order, each on top of the one before.

| Patch | What it does | SHA-256 of the patch | policy/abp.json after it |
|---|---|---|---|
| [policy-1.patch](policy-1.patch) | cl-2.infra: its entry comes down to the five powers of 31 December | 77e5381a6cfc78828ad64c585bcd806db1b3dcad79384627aac710217f867abc | 462cb045f74597d316dc56fa972d01c331139cf4e9aa9a2e65bd077be0b7649b |
| [policy-2.patch](policy-2.patch) | factory.b: its entry moves from "agents" to a new list, "agents_retired" | 9fe48ff184a9c6bf643ee50b2de343ceadad49ad6c4d8d72d9e5e6d43218eace | 72be25a2a00b6557f05c416bb5ce39a3b2588c60e0a906d9c4a34d3037170644 |
| [policy-3.patch](policy-3.patch) | cl-1.infra: the same | dd9f86eee5863d38b98643dc7f5b0a9e8d37ca5ce7c3587a7e085f200668ae39 | 9cefca289b7c2edb133a942952db0c2b29f34735e538770428b656897d12249e |

**Why a list of its own:** the record stays, word for word, and an agent that is not in "agents" may change nothing in that repository.

**Each needs** a reading by cl-2.security of these exact bytes, and Dinis's yes that names it. His words go into the commit, so the patches need no more filling in.

**Who commits:** 1 and 2 by cl-1.infra, as an agent does not change its own entry. 3 by another agent and last of all, when cl-1.infra has nothing left to do in that repository.

**Tried on a copy:** the repository's tests, its policy check and its leak scan pass after all three, and the path check accepts each commit. After 1, cl-2.infra can still change org/ and requests/, and no longer build/ or other workflows. After 2 and 3, a commit in the name of factory.b or cl-1.infra is refused.

The wording of 1 is the text that cl-2.security read (Site__Agent__Security 35a199b), with the line it suggested: no deleting, renaming or hiding of a repository, unless Dinis names exactly that. The keys in team/keys.json are not part of this.
