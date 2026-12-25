# Installing

The short version is the Quickstart in the [README](README.md#quickstart). This
document is the detail behind it.

The skill is one folder of markdown, `skills/experiment-design/`. Nothing runs
on your machine; there is nothing to build.

## Get the files

```bash
git clone https://github.com/Kromatic-Innovation/kromatic-experiment-kit
```

## Claude Code

Copy the skill into your personal skills folder so it is available in every
project:

```bash
mkdir -p ~/.claude/skills
cp -R kromatic-experiment-kit/skills/experiment-design ~/.claude/skills/
```

For a single project instead, copy it into that project's `.claude/skills/`
folder.

Start a new Claude Code session and type `/experiment-design`, or just ask for
help designing an experiment; Claude loads the skill when the request matches
its description. More on skills: <https://code.claude.com/docs/en/skills>.

## Claude.ai

Claude.ai installs skills from a ZIP file of the skill folder. Skills need code
execution turned on (Settings → Capabilities).

```bash
cd kromatic-experiment-kit/skills
zip -r experiment-design.zip experiment-design
```

No `zip` command (common on minimal Linux)? Python's built-in zip tool
produces the same archive:

```bash
python3 -m zipfile -c experiment-design.zip experiment-design/
```

On macOS you can also right-click the `experiment-design` folder in Finder and
choose **Compress**.

Then in Claude.ai go to **Customize → Skills**, click **+**, choose **Create
skill → Upload a skill**, and upload `experiment-design.zip`. Turn the skill on
and ask Claude to help you design an experiment. On Team and Enterprise plans an
owner may need to enable skills first. Details:
<https://support.claude.com/en/articles/12512180-use-skills-in-claude>.

The worked examples live in the repository's `examples/` folder, outside the
skill folder, so they are not part of the ZIP. The skill links to them on
GitHub.

## Optional: connect Krobot

The skill works without any MCP server. With Kromatic's
[Krobot](https://kromatic.com/mcp/krobot) server connected, it can search
Kromatic's knowledge base for methods, case studies and benchmarks. Searching
and reading need no sign-in.

**Claude Code:**

```bash
claude mcp add --transport http krobot https://api.kromatic.com/mcp/krobot
```

This adds Krobot for the current project only. To use it in every project,
add `--scope user`:

```bash
claude mcp add --scope user --transport http krobot https://api.kromatic.com/mcp/krobot
```

**Claude.ai:** go to **Customize → Connectors**, choose **+ Add → Add custom
connector**, name it `Krobot`, and paste `https://api.kromatic.com/mcp/krobot`.
Then turn it on in a chat from **+ → Connectors**.

Setup for other assistants (ChatGPT, Cursor, VS Code and more) is on
<https://kromatic.com/mcp/krobot>.

## Check it works

Ask: *"Help me design an experiment to find out whether freelancers would pay
for a tax-deadline reminder service."* A working skill asks whether your team
has run experiments before, then asks for your learning goal and riskiest
assumption before proposing methods with links to The Real Startup Book. It
should ask you for a fail condition before it writes the card.

## Updating and uninstalling

Update by pulling the repository and copying the folder again (or re-uploading
the ZIP in Claude.ai). Uninstall by removing `~/.claude/skills/experiment-design`
or deleting the skill in Customize → Skills.
