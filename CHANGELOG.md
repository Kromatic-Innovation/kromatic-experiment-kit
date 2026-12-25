# Changelog

All notable changes to this kit are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the kit uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.1.0] - 2026-12-25

First release: the `experiment-design` skill, two card templates, two worked
examples and install instructions.

- **Breaking or behaviour changes:** none; there is no earlier release.
- **Experimental:** the version is below 1.0, so the skill's steps and card
  fields may change in a minor release.
- **Security:** the skill is markdown only and runs no code of its own. If you
  connect the optional Krobot MCP server, your assistant sends its lookups to
  `api.kromatic.com`.
- **Upgrading:** nothing to upgrade from.

### Added

- `experiment-design` skill: walks a founder or product manager from a
  business question to a ready-to-run experiment card — choose the question,
  name the riskiest assumption, pick a method, write a falsifiable prediction
  with a numeric threshold set before running, and define stop conditions and
  the next step for each outcome.
- Learn S.I.M.P.L.E. and Learn S.M.A.R.T. card templates, with field
  definitions taken from Kromatic's published posts.
- Method selection grounded in The Real Startup Book: uses the Krobot MCP
  server when connected, and links the public book pages otherwise.
- Worked examples: a fake door test (Learn S.M.A.R.T.) and a concierge test
  (Learn S.I.M.P.L.E.).
- README quickstart, INSTALL.md for Claude Code and Claude.ai.
- INSTALL.md: a `zip` alternative for systems without it, and the
  `--scope user` option for adding Krobot to every Claude Code project.
- SECURITY.md with a contact, and the license and version inside the skill
  folder, so an installed copy carries both.
- CI checks for skill structure and machine-local paths.
