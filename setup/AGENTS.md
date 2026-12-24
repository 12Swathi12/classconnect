# AGENTS.md

## Commit workflow — required for every commit

Every commit in this repository **must** use the
[`commit-progression-changelog-builder`](setup/.agents/skills/commit-progression-changelog-builder/SKILL.md)
skill:

> `setup/.agents/skills/commit-progression-changelog-builder/SKILL.md`

For each commit:

1. **Ask me for the commit message** before committing anything.
2. Commit the files already staged (do not stage files on your own).
3. **Prepend the progression entry to `CHANGELOG.md`** (3–4 line Progression Summary).
4. Commit `CHANGELOG.md` **separately** as `docs(changelog): record progression for <hash>`.
5. **Push both commits to `origin`.**

The agent lives only in `setup/` — there is no root `.agents/` copy. The single
root `opencode.json` wires it up: `skills` points at `./setup/.agents/skills`, `instructions`
loads this file, and `commands.commit` defines `/commit` from `setup/COMMIT_COMMAND.md`.

Never force-push. Never commit secrets or `android/local.properties`.
