---
name: experiment-design
description: Design a lean business experiment with Kromatic's Learn S.I.M.P.L.E. or Learn S.M.A.R.T. template, grounded in The Real Startup Book. Use when a founder, product manager or team wants to test an idea, validate demand, check an assumption, plan a fake door, smoke test, concierge test, interview round or other customer experiment, or turn a business question into a ready-to-run experiment card with a pass/fail threshold set before it runs.
license: MIT
metadata:
  version: "0.1.0"
---

# Experiment design

Walk the user from a business question to a filled, ready-to-run experiment
card. The card uses one of two templates from Kromatic:

- **Learn S.I.M.P.L.E.** (Small Insights Mean Progress with Lean business
  Experiments) — four boxes, for teams new to experiments.
- **Learn S.M.A.R.T.** (Specific, Measurable, Achievable, Relevant, Timely) —
  the full template, for teams that want more rigour.

Your job is to make the user think harder, not to fill in boxes for them. Ask,
propose, and push back. A half-baked experiment that runs this week beats a
perfect one that never launches — so keep momentum, and keep the design small.

## Sources this skill is built on

Field definitions come only from these Kromatic posts. Do not add fields they
do not describe.

- [Why SIMPLE beats SMART when getting started](https://kromatic.com/blog/s-i-m-p-l-e-before-s-m-a-r-t/) — the Learn S.I.M.P.L.E. template.
- [Templates suck: here's our lean startup template](https://kromatic.com/blog/templates-suck-heres-our-lean-startup-template/) — hypothesis, metric, plan, learning goal, fail condition, time box, results, next step.
- [Our new lean experiment template, and why you shouldn't use it](https://kromatic.com/blog/our-new-lean-experiment-template-and-why-you-shouldnt-use-it/) — the current Learn S.M.A.R.T. layout, including assumptions, the early stop condition, and research versus experiments.

Method choice, worked examples and benchmarks come from
[The Real Startup Book](https://kromatic.com/real-startup-book/), a free field
guide to experiments for finding product/market fit.

## Looking things up: Krobot first, book links as fallback

Kromatic hosts **Krobot**, a public MCP server that serves Kromatic's knowledge
base (blog posts, tools and guides) to AI assistants. Setup:
<https://kromatic.com/mcp/krobot> (all of Kromatic's MCP servers are listed at
<https://kromatic.com/mcp>). Server URL: `https://api.kromatic.com/mcp/krobot`.
No sign-in is needed to search and read.

- **If Krobot's tools are available in this session** (`search_resources`,
  `read_resource`), use them to look up candidate methods, their typical cost
  and time, case studies, and benchmark thresholds before you propose them.
  Quote what they return and give the page link. If a search finds nothing
  useful, fall back to the book links below.
- **If it is not connected**, the skill still works. Use the book links in this
  file and in [references/book-links.md](references/book-links.md), tell the
  user which page to read, and say that numbers you give are the book's
  published benchmarks, not facts about their market. You can mention once that
  connecting Krobot lets you look methods up directly; do not nag.

Never invent a benchmark. If you have no source for a number, say so and ask
the user for their own baseline.

## Step 0 — Pick the template

Ask one question: *Has this team run experiments with a written fail condition
before?*

- **No, or unsure → Learn S.I.M.P.L.E.** Start simple, then figure out how to be
  smart.
- **Yes, or the experiment is expensive, slow or hard to reverse → Learn
  S.M.A.R.T.**

The user can switch at any point. Both templates are in
[templates/](templates/).

## The five steps

Work through these in order. Each step ends with something written on the
card. Do not move on until the current step's output is concrete enough that
someone else on the team could act on it.

### 1. Choose the question → Learning Goal

What is the **one** question whose answer would move this business forward?
A learning goal is broader than a hypothesis — think of it as the epic — but it
must tie back to a real decision the team faces.

- Good: *Is LinkedIn advertising a good channel to reach our customer?*
- Weak: *Test the new landing page copy.* (a task, not a question)

If the user brings several questions, make them choose one. If they cannot say
what decision the answer changes, the question is probably not the riskiest
one yet. Book: [Find the question](https://kromatic.com/real-startup-book/foundations/find-the-question/),
[Asking the right question](https://kromatic.com/real-startup-book/foundations/asking-the-right-question/),
[Index of questions](https://kromatic.com/real-startup-book/the-index/index-of-questions/).

### 2. Name the riskiest assumption → Assumptions

List what has to be true for the business idea to work, as it relates to the
learning goal. Then pick the **riskiest** one: the assumption that is most
likely to be wrong *and* would hurt most if it were. That is what this
experiment tests. Writing assumptions down is the first step towards
compensating for bias.

On a Learn S.M.A.R.T. card this goes in **Assumptions**. On a Learn S.I.M.P.L.E.
card it shapes the **Learning Goal** — there is no separate box.

### 3. Pick a method

Decide what kind of evidence the question needs:

- **Generative research** (open-ended: *who*, *what*, *why*) when you cannot
  yet write a clear, falsifiable hypothesis — for example customer discovery
  interviews or a concierge test.
- **Evaluative experiment** (closed-ended: *will they*, *how many*) when you
  can — for example a fake door, landing page or pre-sales smoke test.
- **Market or product?** Is the risk in whether anyone wants this, or in
  whether this solution delivers it?

Book: [Generative vs. evaluative](https://kromatic.com/real-startup-book/foundations/generative-vs-evaluative/),
[Market vs. product](https://kromatic.com/real-startup-book/foundations/market-vs-product/),
[Index of methods](https://kromatic.com/real-startup-book/the-index/index-of-methods/).

Propose two or three candidate methods from the book (via Krobot when
connected), each with its link, rough cost and time, and why it fits. Prefer
the one that gets a usable answer with the least effort. Let the user choose.

The **Plan** box records how the method will run: what you will build or do,
who it reaches and through which channel, and who does what. Include enough
that anyone involved could run it without more questions.

### 4. Write a falsifiable prediction with a numeric threshold — before running

For an evaluative experiment, write:

- **Hypothesis** — a clear, falsifiable statement with a specific actor and a
  causal relationship. The book's hypothesis checklist spells out its anatomy:
  the change, the impact, the metric and the timeframe. A good experiment
  invalidates its hypothesis about half the time; if it cannot fail, it is not
  worth running. Book: [Hypothesis checklist](https://kromatic.com/real-startup-book/foundations/hypothesis-checklist/).
- **Data** — the metric(s) you will collect. Qualitative data counts. No vanity
  metrics such as a number of likes.
- **Fail Condition** — a specific number on **one** metric that would convince
  the team, beyond reasonable doubt, that the hypothesis is wrong. Prefer a
  fail condition to a success criterion: teams are lenient with success
  criteria and rationalise near-misses. If the fail condition is under 10%,
  then 9.9% is a fail.

**Set the threshold now, before anything runs, and write it on the card.**
If the team cannot agree on a fail condition, the hypothesis is not falsifiable
and the test is meaningless — go back to step 3 and pick generative research
instead. The output of that research should be a hypothesis you *can* test.

For generative research the Learn S.M.A.R.T. template marks Hypothesis and Fail
Condition as optional. Leave them blank, say why, and make sure the
Assumptions box is honest. Still decide in advance how much research is
enough (see step 5).

On a Learn S.I.M.P.L.E. card there is no separate hypothesis or fail-condition
box, and the S.I.M.P.L.E. post deliberately leaves them out. This skill still
asks for the prediction and its threshold, because a result you cannot judge is
not worth collecting. Write them inside **Data**, next to the metric they apply
to. Do not add a box.

### 5. Define stop conditions and the next step for each outcome

- **Time Box** — when the experiment ends. If it is longer than one week,
  challenge it: a smaller test, a better metric, less infrastructure, or a
  narrower learning goal.
- **Early Stop Condition** — the signal right after launch that something is
  broken and you should stop and look (zero visitors, tracking not firing,
  a wrong audience). It catches mistakes before they burn the budget or the
  audience.
- **Next Steps, decided now for each outcome** — what the team will do if the
  fail condition is met, and what it will do if it is not. If both outcomes
  lead to the same action, the experiment will not change anything: redesign
  it or drop it. At the very least a result should say "don't do that again";
  ideally it names the next experiment.

On a Learn S.I.M.P.L.E. card, the time box and early stop go in **Plan**, and
the per-outcome next steps go in **Results & Insights** (filled in before
running, then completed after).

## Output

Produce the filled card as a single markdown block the user can paste into a
doc, issue or wiki page. Use the matching template from
[templates/learn-simple.md](templates/learn-simple.md) or
[templates/learn-smart.md](templates/learn-smart.md). Keep the template's
headings; fill every box. Where the user has not supplied something, write
`TODO:` and the exact question to answer — never invent their data.

Below the card, add:

1. **Before you launch** — a three-to-five item checklist from the method's
   book page (for example: test your own tracking first).
2. **Read more** — the book page for the chosen method and any page you relied
   on.
3. **Credit** — one line: *Template: Learn S.I.M.P.L.E. / Learn S.M.A.R.T. by
   Kromatic (kromatic.com).*

Worked examples: [a fake door test on Learn S.M.A.R.T.](https://github.com/Kromatic-Innovation/kromatic-experiment-kit/blob/main/examples/fake-door-test-learn-smart.md)
and [a concierge test on Learn S.I.M.P.L.E.](https://github.com/Kromatic-Innovation/kromatic-experiment-kit/blob/main/examples/concierge-test-learn-simple.md).

## After the experiment

When the user comes back with results, fill **Results & Insights**: the data,
then *why* it happened. Compare the result to the fail condition written before
the run — not to a number chosen now. Then confirm or revise the next step.
Look at the real data: an 80% conversion from five people, four of whom share
a house with the founder, is not evidence.

## Quality check before you hand over the card

- [ ] One learning goal, tied to a decision.
- [ ] The riskiest assumption is named, not just *an* assumption.
- [ ] The method has a book link and fits generative vs. evaluative.
- [ ] Evaluative: the fail condition is one number on one metric, written
      before running.
- [ ] Time box is a week or less, or the card says why not.
- [ ] Early stop condition exists.
- [ ] Next step differs between outcomes.
- [ ] No invented benchmarks or customer data.
