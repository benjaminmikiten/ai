# /ai: public skills repo

This repo is a public Claude plugin marketplace for generic, shareable skills.

## Structure

- `skills/<name>/SKILL.md`: one folder per skill, shipped as the `skills` plugin
- `.claude-plugin/`: marketplace and plugin manifests
- `setup.sh`: optional; symlinks skills into `~/.claude/skills/` for offline use without the plugin
- `.claude/CLAUDE.md`: this file; explains the repo itself

## What does not belong here

My global `CLAUDE.md` (the system prompt for every machine) lives in my private
`dotfiles` repo at `claude/CLAUDE.md`, not here. Don't add personal instructions,
machine names, private repo names or notes to this public repo.

## Adding to this repo

- New skills go in `skills/<name>/`.
- Repo-level meta instructions (like this) go in `.claude/CLAUDE.md`.

## Plugin marketplace

This repo publishes one plugin, `skills`, whose source is the repo root, so anything dropped under `skills/<name>/SKILL.md` is picked up automatically, with no manifest edits.

To install on any machine:

```
/plugin marketplace add benjaminmikiten/ai
/plugin install skills@benjaminmikiten
```

Run `claude plugin validate .` from the repo root after editing either manifest.

## Conventions for skills

- Keep skills here generic: no references to private repos, task trackers or personal style. Where a skill needs taste, it reads a file the user owns (e.g. `draft-post` reads the user's `VOICE.md`). Personal plumbing goes in a private marketplace instead.
- Give each skill a `README.md` with a "What I've used it on" log. My website's skills page is built from these.
- Leave `version` out of `plugin.json`, so installs track commits and a push to `main` is a release. See `docs/pattern.md`.
