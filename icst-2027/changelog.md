# fuzz-fill paper: responses to comments on the story draft

## 1. Ownership

| Comment | Response |
|---|---|
| **AD:** the difficulty getting the tests accepted came from a lack of ownership in several senses: we didn't hand-write the tests, we had no official mandate, neither we nor the reviewers owned the code under test, and the gaps were too scattered to engage with whoever owned a given area. | Keeping ownership as the central idea, defined as someone who (a) knows the code being tested, (b) is responsible for the contribution and could defend it to reviewers, and (c) can make judgement calls about how the code should be tested. |
| **MC:** LLVM readers might confuse "owner" with CODEOWNERS (which only auto-assigns reviewers) or with LLVM maintainers. Consider "local expert", "author" or "developer with context", or define the term once. | Keeping "owner", with a clear definition the first time it's used. It's general enough not to be confused with CODEOWNERS, and it's memorable. |
| **MC:** say again that the difficulty arose because we were contributing tests for existing code that we hadn't written. | Included in (a). |
| **AD:** one dimension is that we didn't own the tests themselves, since tooling generated them. | The PR threads show reviewers rarely commented on what the generated tests looked like, even when they were obviously fuzzer-derived. What we lacked was knowing the *least* rework needed to make a test acceptable; an owner would know that, while we found out one review round at a time. |
| **AD:** we weren't adding the tests as part of an official team with a mandate to do so. | Kept; individual and team mandate treated as a single point. |
| **AD:** the gaps were scattered, so there was no single group of people who owned a large area with lots of gaps for us to work with. | We actually dealt mostly with the same small group of reviewers, so the effect was on automation, not on relationships: tests for different areas couldn't be generalised. Conventions also differed by area (e.g. SPIR-V reviewers accepted tests in new files; AMDGPU reviewers asked for them to go in existing ones). |
| *(new)* Who held ownership during review? | Reviewers had the knowledge and authority to make the calls, but their time is limited and they cover many areas. Without an owner, every decision about form and placement had to be settled with them, at the cost of their time. |
| *(new)* Knowing whether a gap *should* be filled. | Part of (a): when gaps were flagged on PRs, owners sometimes removed dead code or explained a line as a deliberate defensive check instead of adding a test. For existing code we couldn't make that call, so every gap got a test. |
| **MC:** reviewers are understandably less inclined to give detailed feedback on a PR that only adds a coverage test than on one that changes compiler logic. | Framed as limited reviewer *time*, not lack of interest. Reviewers want a good test suite, which is why the motivation for our tests was never questioned. |
| **MC:** a PR consisting of a single test naturally invites a lot of scrutiny, because the whole review focuses on that one case and there's no accompanying code change to justify the design choices. | Included, but as an impression rather than a finding, since it's hard to show with our data. |
| *(industry framing)* | AMD is the perspective we write from: why we care (AMD's compilers are built on upstream LLVM), the tool, and the CI deployment. Many reviewers are AMD engineers reviewing as LLVM community members, and we present that as a feature of developing upstream first. |

## 2. Where the surprise is

| Comment | Response |
|---|---|
| **AD:** the paragraph makes the right points but reads a bit like a sob story, or as if we were naive. The aim should be to convey the psychology of review burden, risk and fear when nobody feels ownership. **MC:** we did expect review, because presenting a test forced somewhat arbitrary choices; what we didn't expect was how much iterative effort those choices took to settle. **AD:** the list of things reviewers cared about doesn't sound surprising. | Reframed. We expected review, and expected **clear patterns to emerge** after a few submissions that we could automate. They didn't. Whether a test followed the conventions was always a reviewer's judgement, with no check we could run in advance. Punchline: the cost of getting a test accepted had nothing to do with how useful it was. |
| **MC:** avoid saying the conventions were "hard to articulate". The sharper claim is that conformance is ultimately subjective: there's no automated check, and another maintainer has to judge whether a test fits. **AD:** be careful not to make the LLVM community sound inarticulate. | Adopted: conformance is a matter of judgement. |
| **MC:** give concrete examples of the contrast in cost: #188962 and #188950 merged within hours, while #200414 took about two weeks with many commits and placement changes. | Told as a story, through contrasting cases, rather than measured (too few PRs for a metric): a SPIR-V test accepted with no comments; #188285, where getting the format right meant changing compiler source; #186069, the vector vs. scalar question; #200414, four placement attempts. |
| *(new)* Caveat on "no patterns". | Patterns did form *within* one pass (after #188285 the next three SPIR-V tests went through with no comments) but didn't carry over to other areas. And the most expensive PR came last, so there was no learning curve. |

## 3. Ownership in the first paragraph

| Comment | Response |
|---|---|
| **AD:** the ownership point was easy to miss on a first read, despite being the heart of the paper. Tease the contrast between gaps in existing code (no clear owner) and PRs (obvious owner) up front. **MC:** agreed. | The first paragraph gives the whole arc: tool → useful tests that were expensive to get accepted → ownership was the difference → reporting gaps on PRs largely removed the friction. It includes a short gloss of "owner" matching the full definition, which comes early in the intro. |

## 4. The ending

| Comment | Response |
|---|---|
| *(framing)* | The general lesson is ownership: tool output should go to the people who own the code. AI-generated contributions come in as the final sentence, backed by AI use we observed in the PR threads (other LLM-based review tools, Claude-assisted reviews and fuzzers). |
| **MC:** we realised that asking reviewers to land standalone coverage tests doesn't scale, because it takes review time that could go elsewhere. LLVM's AI Tool Use Policy has a similar "golden rule": a contribution should be worth more to the project than the time it takes to review. Say clearly that the tests were still useful. | Adopted. *MC, are you happy for us to cite the policy?* |
| **MC:** say that we always kept a human in the loop, because we wanted to learn how review worked. Fully automated contributions would go against the AI Tool Use Policy and were never the plan. | Adopted; #199808 supports it (a reviewer asked about a human in the loop and was supportive once we confirmed one). |
| **MC:** don't lean only on "coverage". Coverage without meaningful checks can sound empty; something like "test-suite reliability" might land better. | Keeping "coverage" for what we measured, and framing the purpose as detecting changes in behaviour. We avoid "reliability" because in testing research it usually means flaky tests. The Context section will explain why coverage means more for LLVM's characterisation tests, whose autogenerated checks capture the output. |

## 5. Other comments

| Comment | Response |
|---|---|
| **MC:** say "open-source LLVM", and don't call the compiler a "product": it isn't sold, and the wording matters for AMD's internal review. | Adopted. |
| **AD:** "accepting them" should read "getting them accepted" or "getting them merged". | "Getting them merged". |
| **AD:** "its design" is a bit grand for a test, though the point is right. | Replaced with something plainer. |
| **AD:** "the tooling" comes out of nowhere at the point where we switch to PRs. | We name fuzz-fill and its gap reports where they first matter. |
| **AD:** "developers addressed the gaps": always, or only often? Some ignored them. | Hedged to match the data: most authors responded, often within hours. |
| **AD:** "a defensive check" reads as more than an explanation. **MC:** we mean code like an assertion, `llvm_unreachable` or an early return for argument validation. | Clarified: the unreached code *was* a defensive check. |
| **AD:** unclear what "reviewers adopted our reporting" means: did they run the tool themselves? **MC:** no, but reviewers did ask authors to address our reports before approving (e.g. on #212755). | Narrowed to "some reviewers repeated our reports in their own reviews" (#212755, #217965). |
| **MC:** academic readers may not realise what a test involves: a test file, the tool that runs the compiler, flags, and which intermediate representation to use. The same gap can be covered validly in several ways, so reviewers are choosing between designs, not just checking coverage. | One sentence in the intro listing the choices; the full explanation in the Context section. |
| **MC:** mention that in early PRs we inserted an abort at each uncovered line and showed the existing suite still passed, proving no test reached it. Also cite LLVM's DeveloperPolicy on test cases. | Both go in Context and the existing-code section. |
| **MC:** the tool produced a program and a candidate way to run it, but that wasn't the only way to cover a gap; we also worked out manually how to fit each test in. | Clarified: we never edited the generated programs, but we did manual work on **placement and format**, which are exactly the decisions an owner would have made. |

## Tone checklist

- The compiler is never a "product". Conventions are a matter of judgement, not poorly explained.
- Review cost is limited reviewer time, not reluctance. Where reviewers taught us something, we say so.
- No suggestion that a vendor's contributions deserve a lower bar.
- AMD is our perspective, not the source of the friction.
- Our expectations were reasonable; the surprise is that no patterns emerged.
- The tests were useful, and a human was always in the loop.
- Claims match the evidence ("some", "often"); acknowledge the small sample; don't idealise owners (#214491).
- Style: "we", concrete anecdotes, expected → happened → learned.

## Open questions

1. **Judgement vs. knowledge:** is the ability to make judgement calls a separate part of ownership, or does it follow from knowing the code?
2. **Quoting:** do we name reviewers when quoting PR threads, or paraphrase and cite PR numbers only?
3. **AI policy (MC):** are you happy for us to cite LLVM's AI Tool Use Policy?