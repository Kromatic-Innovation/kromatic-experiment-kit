# Example: concierge test on a Learn S.I.M.P.L.E. card

A worked example of the output the `experiment-design` skill produces. The
company, numbers and people are invented for illustration.

**Situation.** Two founders want to build an app that plans a week of family
dinners around a child's food allergies. They have interviewed parents and
heard the pain many times, but they have never run an experiment. Before
writing code, they want to see whether doing the planning actually helps, and
whether parents will pay for it.

**Method.** [Concierge test](https://kromatic.com/real-startup-book/3-generative-product-research/concierge-test/),
from The Real Startup Book's generative product research: deliver the service
by hand to a few real customers. This is the team's first experiment, so they
use Learn S.I.M.P.L.E.

---

# Learn S.I.M.P.L.E. experiment card

## Learning Goal

Does a weekly dinner plan built around a child's allergies solve a real problem
for busy parents — enough that they pay for a second week? (Riskiest
assumption: that the plan saves them real effort, not just a nice-to-have.)

## Data

- Whether each parent pays $12 for week two.
- What they cooked from the plan, what they skipped, and why (a short call
  after each week).
- How long each plan takes us to make, step by step.

Prediction, set before running: at least 3 of the 5 parents pay for week two.
**If 2 or fewer pay, we were wrong** that the plan is worth paying for as it
stands.

## Plan

- Recruit 5 parents from the 12 we interviewed whose children have a
  diagnosed food allergy and who cook most dinners at home. Week one costs $12,
  paid up front; we tell them it is an early, hands-on service.
- Each Sunday we email a 5-dinner plan and a shopping list built in a shared
  spreadsheet. Sam writes the plans; Ana handles the calls and payments.
- 15-minute call with each parent on Friday.
- Time box: Sunday 2026-12-06 to Saturday 2026-12-19 — two weeks, the
  shortest run that includes a renewal decision.
- Stop early if: any plan includes an ingredient a parent has flagged as an
  allergen (stop and fix the checking step before sending another), or fewer
  than 3 parents open the first plan.

## Results & Insights

Decided before running:

- **If 3 or more pay for week two:** write down the steps we repeated every
  time and which ones must stay human, then run a landing page smoke test to
  see if strangers sign up.
- **If 2 or fewer pay:** use the call notes to find out whether the problem is
  the plan, the price or the format, and run one more week with the change
  before deciding whether to stop.

After running: *(the data, why it happened, and the next step we are taking)*

---
Template: Learn S.I.M.P.L.E. by Kromatic (kromatic.com).

**Before you launch**

- [ ] Write the value proposition in one sentence: "We help parents of
      children with allergies plan a week of safe dinners so they stop
      checking every label at 6pm."
- [ ] Map every manual step we will do, as if a new teammate had to follow it.
- [ ] Charge something from the first week, however little. People who pay tell
      you sooner when it is not worth it.

**Read more:** [Concierge test](https://kromatic.com/real-startup-book/3-generative-product-research/concierge-test/) ·
[Generative vs. evaluative](https://kromatic.com/real-startup-book/foundations/generative-vs-evaluative/)
