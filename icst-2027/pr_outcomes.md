# PR gap reporting: outcomes by PR (draft coding, to verify)

Coded from the PR discussion threads only. Commits weren't checked, so "test added" means the author *said* they added one. Response time is measured from the fuzz-fill comment to the author's first reply about it.

| PR | Area | Lines flagged | Outcome | Response time | Notes |
|---|---|---|---|---|---|
| #215794 | SPIR-V | 1 | Test added | ~20 min | "That makes sense here, added the test" |
| #212999 | SPIR-V | 7 | Tests added (partly) | ~1 h | A rerun still found 5 lines uncovered; no further reply |
| #214491 | LoopVectorize | 2 | Code removed, then reinstated with a test | ~15 min | Author thought the lines were unreachable; a later fuzzer crash report showed they weren't |
| #212536 | AMDGPU | 1 | Explained as unreachable (defensive check), kept without a test | ~2 h | Clear example of the owner's knowledge |
| #212539 | AMDGPU | 2 | Test added for 1 line; the other judged too hard to construct by hand | ~2.5 h | Author asked whether fuzz-fill had a candidate input; it didn't |
| #212507 | AMDGPU | 1 | Already covered (a test was added after the commit we analysed) | ~2.5 h | Tool timing issue; author first called it a false positive |
| #213202 | AMDGPU | 3 | Tests added for part of the flagged code | ~1 day | |
| #212305 | AMDGPU | 1 | Test added | ~2 days | "Added a new test" |
| #217396 | AMDGPU | 1 | Test added | ~4 days | We posted this one ourselves |
| #213986 | Clang/SPIR-V | 2 | Acknowledged, deferred | ~4 days | "This is a good catch"; PR later closed for unrelated reasons |
| #180039 | LV | 1 | Code removed | ≤5 days | "That piece is not needed… removed" |
| #233470 | GlobalISel | 5 | Tests added for all 5 lines | ~7 days | We gave AI-written tests for 2 lines; author says disabling each path makes its test fail. *Check the "AI replied" note in the file.* |
| #201675 | AMDGPU/StructurizeCFG | ? | Tool-suggested test added | — | "added test suggested by @mgcarrasco's tool … PR has now verified coverage" |
| #242110 | CodeGenPrepare | 1 | **Our suggested test was added** (checked with Alive2) | ~30 min (thanks) | "Thanks for the help."; the PR has a commit adding the test MC recommended |
| #212755 | AMDGPU | 5 | **Reviewer pointed the author to our report** | — | Reviewer, at approval: "check the comment about missing test" |
| #217965 | SPIR-V | 4 | **A reviewer posted the report in their own review** | — | PR authored by MC; outcome on the flagged lines unclear |
| #218955 | AMDGPU | 2 | Tests edited in later commits; **to check** whether they cover the flagged lines | — | Discussion turned to restoring old code |
| #211465 | AMDGPU | 5 | Tests edited in later commits; **to check** whether they cover the flagged lines | — | No reply in the thread; merged |
| #211937 | AMDGPU | 1 | No response (review moved to another PR) | — | |
| #199808 | Clang | 2 | Discussion of the AI Tool Use Policy, not the lines | — | Reviewer asked about a human in the loop; supportive once it was confirmed |

## Rough tallies (out of 20 PRs, by thread text)
- Tests added (fully or partly): **8** (#215794, #212999, #212305, #217396, #213202, #212539, #233470, #201675), plus #214491 eventually
- Code removed: **2** (#180039, #214491)
- Explained as unreachable or too hard to reach: **1–2** (#212536; one line on #212539)
- Acknowledged, deferred: **1** (#213986)
- Already covered / tool timing: **1** (#212507)
- Reviewer reused or endorsed the report: **2** (#212755, #217965)
- Our suggested test added: **2** (#242110, #201675)
- Tests edited later, effect on the gaps not yet known: **2** (#218955, #211465)
- No response / discussion moved elsewhere: **2** (#211937, #199808)

## To do
- [ ] **#218955, #211465:** rerun gap finding on the merged commit to see whether the later test edits cover the lines we flagged. If they do, these move to "tests added", with the caveat that the author didn't reply about it in the thread.
- [ ] **#212999:** same rerun on the merged commit, since 5 lines were still uncovered at the last report.
- [ ] **#233470:** check on GitHub whether "AI replied" is the author's own footer.

## Observations against the story's claims
- **"Developers addressed the gaps themselves, often within a day":** about half the authors replied within hours, the rest within days. "Often" holds; "usually" would be overclaiming.
- **"None of the resulting discussions concerned format or placement":** holds. No coverage-related exchange discusses which file a test goes in or what form it takes.
- **"Removed dead code, or explained that the code was unreachable":** both happen (#180039, #214491, #212536). #214491 is a useful caveat: the author's judgement that the code was unreachable turned out to be wrong.
- **"Reviewers adopted our reporting":** two clear cases (#212755, #217965). That's enough for a careful claim, not a broad one; probably "some reviewers".
- **"Tests that we suggested … were accepted easily":** #201675, #233470 and #242110 support this; check that #242110's test actually landed.