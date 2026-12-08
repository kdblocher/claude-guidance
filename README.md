# claude-guidance

A Claude Code plugin with shared rules for writing, planning and agent work.

| Part | Loads | Contents |
|---|---|---|
| `core.md` | At session start, via a `SessionStart` hook | Restraint, working style, finishing a feature, writing for people |
| `skills/commit-messages` | When writing a commit message | Titles, today → problem → fix bodies, performance commits |
| `skills/writeups` | When writing an investigation, bug report or verdict | Shapes for each, editing someone else's draft |
| `skills/agent-instructions` | When writing prompts, CLAUDE.md, memories or skills | Sentence rules, skill design |
| `skills/planning-docs` | When writing plans, design docs or decision logs | Compactness, framing, rigor, decision logs |

Keep `core.md` under 10,000 characters. Claude Code truncates longer hook output.

## Use it in a project

Add this to the project's `.claude/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "claude-guidance": {
      "source": { "source": "github", "repo": "kdblocher/claude-guidance" },
      "autoUpdate": true
    }
  },
  "enabledPlugins": { "guidance@claude-guidance": true }
}
```

Each person then installs it once, from the project folder:

```sh
claude plugin marketplace add kdblocher/claude-guidance
claude plugin install guidance@claude-guidance --scope project
```

The install command alone fails with "not found in marketplace" until the first command has run. Neither command
needs a GitHub login.

## Updates

The plugin has no `version`, so installs track the latest commit. With `autoUpdate` on, Claude Code picks up new
commits at startup. Otherwise run `claude plugin update guidance@claude-guidance`.

## Check changes

```sh
claude plugin validate .
bash hooks/session-start.sh | wc -c   # must stay under 10000
```
