# Example: fake door test on a Learn S.M.A.R.T. card

A worked example of the output the `experiment-design` skill produces. The
company, numbers and people are invented for illustration.

**Situation.** Ledgerly is a bookkeeping app for freelancers. Several users have
asked for a way to send their books straight to their accountant. Building a
proper accountant portal would take the team about six weeks. Before that, they
want to know whether enough users would actually use it.

**Method.** [Fake door test](https://kromatic.com/real-startup-book/2-evaluative-market-experiments/value-proposition-test/fake-door-smoke-test/)
— an internal one, meaning a button inside the existing product — from The
Real Startup Book's evaluative market experiments. The
team has run experiments with fail conditions before, so they use Learn
S.M.A.R.T.

---

# Learn S.M.A.R.T. experiment card

## Learning Goal

Do our active freelancers want to hand their books to an accountant from inside
Ledgerly? Informs the decision: build the accountant portal next quarter, or
not.

## Assumptions

- Freelancers who use Ledgerly also work with an accountant.
- They would rather share from the app than export a spreadsheet and email it.
  **← riskiest: the whole portal depends on it, and we have only anecdotes.**
- A one-click share is enough; accountants will not insist on their own tools.

## Hypothesis

If active freelancers see a "Share with my accountant" button on the Reports
page, at least 3% of those who view the page will click it within 7 days.

## Data

- Active users who view the Reports page, and how many of them click the
  button — click-through rate = users who clicked ÷ users who viewed.
- Free-text answers on the reveal page ("What would you want your accountant
  to see?").

## Fail Condition

Click-through rate **below 3%** after at least 500 users have viewed the
Reports page. The book's
[fake door page](https://kromatic.com/real-startup-book/2-evaluative-market-experiments/value-proposition-test/fake-door-smoke-test/)
puts typical interest in an in-product button at 2–5%; below 3% we treat it
as no better than a routine button. If fewer than 500 users view the Reports
page in the time box, the result is inconclusive: extend once by a week, and
if it is still under 500, decide on the reveal-page answers alone.

## Plan

- Add a "Share with my accountant" button to the Reports page, styled exactly
  like the existing "Export CSV" button. No new colour, no "New!" badge.
- Clicking opens a reveal page: "We're building this. Want to know when it's
  ready?", an email opt-in, one optional question, and a link back to Reports.
- Track button impressions and clicks as product-analytics events. Priya clicks
  it herself before launch and confirms both events arrive.
- Shown to all active users on web. No ads, no email push.

## Time Box

Monday 2026-12-07 to Sunday 2026-12-13 (one full week, to cover day-of-week
usage).

## Early Stop Condition

After 200 users have viewed the Reports page, zero click events recorded → stop and check the
tracking. Also stop if support receives more than three complaints about the
button.

## Results & Insights

*(Filled after running.)*

## Next Steps

- **If the fail condition is met (CTR below 3%):** drop the portal from next
  quarter. Read the reveal-page answers for a smaller need (for example, a
  better export).
- **If it is not met (CTR 3% or above):** interview ten of the clickers about
  how they work with their accountant today, then run a pre-sales test with
  accountants before building.

---
Template: Learn S.M.A.R.T. by Kromatic (kromatic.com).

**Before you launch**

- [ ] Click the door yourself and see both events land in analytics.
- [ ] The button looks like every other button on the page.
- [ ] The reveal page says honestly that the feature is not built yet.
- [ ] Do not change the copy or placement mid-test.

**Read more:** [Fake door test](https://kromatic.com/real-startup-book/2-evaluative-market-experiments/value-proposition-test/fake-door-smoke-test/) ·
[Hypothesis checklist](https://kromatic.com/real-startup-book/foundations/hypothesis-checklist/)
