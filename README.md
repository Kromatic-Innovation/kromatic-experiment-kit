# kromatic-experiment-kit

**An open-source (MIT) Claude skill that designs lean business experiments**
using [Kromatic](https://kromatic.com)'s Learn S.I.M.P.L.E. and Learn S.M.A.R.T.
templates, grounded in [The Real Startup Book](https://kromatic.com/real-startup-book/).

Tell it a business question. It walks you through choosing the question that
matters, naming your riskiest assumption, picking a method from the book,
writing a prediction with a pass/fail number set *before* you run anything,
and deciding when to stop and what you will do with each result. You get a
filled experiment card in markdown, ready to run.

Version 0.1.0, the first release. See [CHANGELOG.md](CHANGELOG.md).

## Quickstart

Paste this prompt into Claude Code:

```
Clone https://github.com/Kromatic-Innovation/kromatic-experiment-kit and copy its skills/experiment-design folder into ~/.claude/skills/ (create that folder if it does not exist).
Then read ~/.claude/skills/experiment-design/SKILL.md and follow it to help me design an experiment for this question: <your business question>.
If the Krobot MCP server (https://api.kromatic.com/mcp/krobot) is connected, use it to look up methods; otherwise use the book links in the skill.
```

Using Claude.ai instead? See [INSTALL.md](INSTALL.md#claudeai).

## What's in it

| Path | What it is |
|---|---|
| [`skills/experiment-design/SKILL.md`](skills/experiment-design/SKILL.md) | The skill: the five-step design conversation and the output rules |
| [`skills/experiment-design/templates/`](skills/experiment-design/templates/) | Blank Learn S.I.M.P.L.E. and Learn S.M.A.R.T. cards |
| [`skills/experiment-design/references/book-links.md`](skills/experiment-design/references/book-links.md) | The Real Startup Book pages the skill uses when no MCP server is connected |
| [`examples/fake-door-test-learn-smart.md`](examples/fake-door-test-learn-smart.md) | Worked example: a fake door test on a Learn S.M.A.R.T. card |
| [`examples/concierge-test-learn-simple.md`](examples/concierge-test-learn-simple.md) | Worked example: a concierge test on a Learn S.I.M.P.L.E. card |

## Which template?

- **Learn S.I.M.P.L.E.** (Small Insights Mean Progress with Lean business
  Experiments) has four boxes: Learning Goal, Data, Plan, and Results &
  Insights. Use it if your team is new to experiments. Why:
  [SIMPLE before SMART](https://kromatic.com/blog/s-i-m-p-l-e-before-s-m-a-r-t/).
- **Learn S.M.A.R.T.** (Specific, Measurable, Achievable, Relevant, Timely)
  adds Assumptions, Hypothesis, Fail Condition, Time Box, Early Stop Condition
  and Next Steps. Each extra field guards against a specific trap. Why:
  [our lean startup template](https://kromatic.com/blog/templates-suck-heres-our-lean-startup-template/)
  and [our new lean experiment template](https://kromatic.com/blog/our-new-lean-experiment-template-and-why-you-shouldnt-use-it/).

The skill asks which fits and lets you switch.

## Better with Krobot

[Krobot](https://kromatic.com/mcp/krobot) is Kromatic's free MCP server for
AI assistants. With it connected, the skill looks up methods, case studies and
benchmarks from Kromatic's knowledge base instead of only linking to them. No
sign-in is needed to search and read. Setup steps for each assistant are in
[INSTALL.md](INSTALL.md#optional-connect-krobot).

## Scope

This kit is meant to be genuinely useful to founders and product managers: an open-source skill that helps them design better experiments with Kromatic's methods and The Real Startup Book.

It covers designing experiments, kept accurate to Kromatic's published methods.
Features beyond experiment design are out of scope.

## Credits and license

[Kromatic](https://kromatic.com) created and owns the **Learn S.M.A.R.T.** and
**Learn S.I.M.P.L.E.** templates. Some earlier Kromatic publications of them are
licensed [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), and
those copies keep that license. As the owner, Kromatic releases the versions in
this repository under MIT.

The code and text in this repository are released under the
[MIT License](LICENSE). To report a security problem, see
[SECURITY.md](SECURITY.md).

The skill draws on and links to
[The Real Startup Book](https://kromatic.com/real-startup-book/) and Kromatic's
blog. Those are separate works with their own terms (the book is licensed
CC BY-SA 4.0), and the MIT License here does not cover them.
