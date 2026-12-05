\section{Introduction}\label{sec:introduction}

This paper discusses our experience at AMD of building and deploying \fuzzfill{},
a tool that identifies coverage gaps in the [add ``open-source'' here] LLVM compiler and generates tests to fill them.
Our main finding is not about the effectiveness of the tool:
the tests it produced covered their target lines and were generally agreed to be useful.
Instead,
we report on the challenges of getting those tests accepted \textit{upstream} (into LLVM's main open-source repository).
Our experience suggests a limit to what test-improvement tools can automate.
The judgement calls on test design that reviewers care about depend on local knowledge that is held by the code's owners and is difficult to codify.
[Make this paragraph give the whole arc. Add: (1) a short gloss of ``owner'' that matches the full definition later (knows the code; responsible for the contribution and could defend it; can make the judgement calls about how to test it); (2) the contrast: gaps in existing code had no owner, PRs have an obvious one; (3) a hint at the result: when we reported gaps on PRs instead, the friction largely disappeared.]

Code coverage is a widely used,
if imperfect,
measure of testing thoroughness.
Improving the coverage of a test suite is a standard and uncontroversial goal.
[Optional: a short clause on why coverage matters more in LLVM, i.e. its characterisation tests pin down output, so an uncovered line means a change there would go unnoticed. Full explanation goes in Context.]
With this in mind,
we created a tool to identify coverage gaps in LLVM and generate tests to fill them.
[Add the AMD motivation: our compilers are built on upstream LLVM and we develop upstream first, so the quality of LLVM's test suite matters to us.]
Prior work has documented the challenges of persuading developers to adopt a tool.
In contrast,
we ran the tool ourselves and contributed its output directly.
We expected that,
if reviewers agreed that the tests were useful,
then accepting them would be straightforward.
[Change ``accepting them'' to ``getting them merged''. Also adjust this expectation to match the new framing of the surprise: we expected review and some discussion of conventions, but also expected clear patterns to emerge after a few submissions that we could automate. As written it can read as naive.]
[Add one sentence on what a test involves: a test file, the tool that runs the compiler, flags, and which IR level; the same gap can be covered in several valid ways.]

Reviewers did indeed agree that coverage-improving tests were a useful addition.
[Optional: a short clause on the abort trick (no existing test failed with an abort on the uncovered line) to show that establishing the gaps was the easy part.]
However,
to our surprise,
getting each test into a form reviewers would accept proved to be a highly manual and time-consuming process.
[Reframe the surprise around patterns not emerging, rather than review itself. Also add: we never edited the generated programs, but did manual work on placement and format, which are exactly the decisions an owner would make.]
We expected to need to ensure that our tests followed LLVM testing conventions;
we did not expect those conventions to be so hard to articulate,
and therefore to automate.
[Replace ``hard to articulate'': conforming to conventions is a matter of a reviewer's judgement, with no automated check, so we couldn't know a test was acceptable until someone with context said so.]
At a high level,
reviewers cared about the format of the test,
the location of the test,
and whether its design made sense,
e.g. why it relied on \texttt{-O1} or used vectors where scalars seemed sufficient.
[Present this list as the expected checklist, not the surprise. Replace ``its design'' with something plainer, e.g. ``the choices behind it''.]
They had strong preferences that varied by test,
and sometimes between reviewers,
making it hard to codify their feedback.
[Add: preferences also varied by area (SPIR-V tests in new files accepted without comment; AMDGPU reviewers asked for existing files). Patterns formed within one pass but didn't carry over, and the most expensive PR came last, so there was no learning curve.]
The cost of incorporating new tests therefore varied enormously:
some were merged within a few hours,
while others took weeks and several iterations to merge.
[Consider describing cost in review rounds and changes rather than wall-clock time, e.g. no review comments vs. four placement attempts. Add the punchline: the cost had nothing to do with how useful the test was.]
As a result,
our impact was modest,
and it was difficult to see how this could be scaled.
[Possibly add the ``golden rule'' from LLVM's AI Tool Use Policy here (a contribution should be worth more than the time it takes to review; check with MC) and restate that the tests were still useful. Could go in the ending instead.]

Reflecting on this,
we realised that our tests lacked an owner:
someone with the context to justify their design and to make the judgement calls over format and location that reviewers cared about.
[Expand into the full definition, worded to match the gloss in paragraph 1. Then summarise the ways we lacked ownership: we didn't write the code under test; we had no mandate; the gaps were scattered, so lessons didn't generalise; we couldn't judge whether a gap should be filled at all. Add: reviewers had the knowledge and authority, but their time is limited, so every decision cost them time. Optional (from AD): reword ``we realised'' so it doesn't sound as if we had assumed there was an owner, e.g. ``it became clear that the difficulty stemmed from''.]

We therefore shifted our focus to pull requests (PRs),
which have a clear owner.
We did not ask developers to use the tooling themselves:
we simply reported coverage gaps in their PRs as part of review.
[``the tooling'' comes out of nowhere: name fuzz-fill and its gap reports here, or earlier.]
The challenges above largely disappeared:
developers addressed the gaps themselves,
often within a day,
and none of the resulting discussions concerned format or placement.
[Hedge ``developers addressed the gaps'' to match the data, e.g. ``most''. Tests were added in at least 8 of 20 PRs; some PRs had no response.]
Their responses varied:
they added tests,
removed dead code,
or explained that the code was unreachable in practice (e.g. a defensive check).
[Clarify: the unreached code \emph{was} a defensive check, e.g. an assertion or early return (\#212536).]
Reviewers adopted our reporting,
posting the gap reports in their own reviews and requesting that developers address the gaps.
[Narrow to ``some reviewers'' (\#212755, \#217965).]
Tests that we suggested as part of this workflow were accepted easily.
[Evidence: \#242110, \#201675, possibly \#233470.]

Tooling that meets an uncontroversial need,
such as improving coverage,
can still struggle to make an impact if its output arrives without an owner:
someone with the context to make,
and explain,
the judgement calls that reviewers care about.
[Keep ``coverage'' but frame the purpose as detecting changes in behaviour; avoid ``reliability''. Keep this description of an owner consistent with the definition.]
Our experience suggests that while tools are well suited to the systematic parts of test improvement,
such as finding gaps and generating candidate tests,
judgements about test design depend on localised knowledge best held by the developers who own the code.
This is increasingly relevant as AI-generated contributions become more common,
and maintainers seek to avoid accumulating large volumes of generated code for which no developer is responsible.
[Keep AI as the final sentence. Possibly support it with what we observed in the PR threads (other LLM-based review tools, Claude-assisted reviews and fuzzers), the AI Tool Use Policy (check with MC), and that we always kept a human in the loop.]