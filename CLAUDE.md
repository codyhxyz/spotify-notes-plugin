# spotify-notes — Claude Code plugin

This repo is a **Claude Code plugin**. The rules below apply to every session that opens anywhere in this tree. For the full end-to-end workflow (scaffold → build → test → host → submit), invoke the `create-claude-plugin` skill.

## Directory invariants

- All component directories (`skills/`, `agents/`, `hooks/`, `monitors/`, `bin/`) live at the **plugin root**.
- **Only** `plugin.json` and `marketplace.json` live inside `.claude-plugin/`. Never put components there — installation will silently fail.

## Path rules

- Every hook command, MCP `command`/`args`/`env`, monitor command, and script reference uses `${CLAUDE_PLUGIN_ROOT}/...`.
- Never use absolute paths. Never use `..` traversal. Plugins are copied to `~/.claude/plugins/cache/` on install and both will break.
- For state that must survive plugin updates, use `${CLAUDE_PLUGIN_DATA}` instead. Notes files land at `${CLAUDE_PLUGIN_DATA}/notes/<track-id>.md`.

## Naming rules

- Plugin `name` is `spotify-notes` (kebab-case). Don't rename without running `create-claude-plugin`'s `rename-plugin.sh`.
- Skill namespace is `/spotify-notes:<skill-name>`.

## Manifest rules

- `version` lives in `plugin.json` only. Setting it in `marketplace.json` is silently ignored.
- Bump `version` on every behavior change.
- Keep `plugin.json` + `marketplace.json` in sync on `name`, `description`, `author`, `homepage`, `repository`, `license`, `keywords` — run `sync-plugin.sh` from `create-claude-plugin` if they drift.

## Product scope (don't over-expand)

- **In scope:** track detection via local desktop-player IPC (macOS AppleScript, Linux `playerctl`/MPRIS), flat-file markdown notes per track, grep/list across saved notes.
- **Out of scope:** Spotify Web API, OAuth, anything cloud-synced, anything that requires a Spotify Premium account. The whole point is to avoid auth complexity. If a feature needs an access token, it belongs in the `spotify-notes` web app, not this plugin.

## Always-run commands

Before claiming the plugin works:

```bash
claude plugin validate .
```

## Skill description rule

Frontmatter `description` describes **when to use**, not **what it does**. Start with "Use when...". The skill body is where the workflow lives.
