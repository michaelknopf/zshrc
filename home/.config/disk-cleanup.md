# Disk cleanup preferences

Patterns learned from past `/mk:disk-cleanup` runs. The user cleans aggressively: when an item regenerates or is old work, the default is **delete**.

## Delete

- **Every regenerable cache, at any size.** Go build and module caches, golangci-lint, npm, pnpm, uv, Terraform plugins, Terragrunt, `~/.cache/gh`, old Playwright builds, app updater zips (Linear, NordVPN), debug logs such as `firebase-debug.log`.
- **uv cache, even while `uv run` jobs are running.** Asked once (2026-12); the user said to prune anyway rather than wait.
- **All unused Docker data, including named local dev database volumes** (`user-local_*` and the like). Resetting a local stack to an empty database is fine.
- **Generated experiment output.** Eval and labeling traces (data-lab `private/data/**/traces.jsonl`, ~9 GB), trained model checkpoints and outputs (savi-sage `model.safetensors`).
- **Claude Code transcripts of archived sessions,** at any age, using the command's `prune-transcripts.py`.
- **Stale worktrees, whatever their PR state or uncommitted changes.** Last commit over 30 days ago in any repo; in data-lab, anything not touched today. Keep worktrees of work in progress, which the user names (for example the text protection studies). Keep local branches.
- **Research data in repos' gitignored `private/` folders and in `~/.savi-lab`,** inputs as well as outputs: corpora (`rows.jsonl`), study attachments, test datasets (scamwise-service `golden-dataset.zip`), Audacity projects of test calls (voice-agent `private/pirate_voice`). Leave the copies inside worktrees still in use.
- **One-off work folders in `~`.** Session exports and migrations (`~/claude-session-exports`, `~/claude-session-migration`), experiment folders (`~/savi-triage-experiment`).
- **Old screen recordings and test-call videos** in `~/Downloads` and `~/Documents`. Move them to Trash rather than `rm`.

## Keep

- **Transcripts of every unarchived Claude session, in any account, however old.** A 2026-12 run deleted them, and 15 open sessions lost their conversations for good.
- **Claude's session notes** (`~/Library/Application Support/Claude/side-session-notes`). They hold journals and to-do lists that exist nowhere else.
- See the standing decisions in the command: simulators, Android, Xcode, app bundles, Chrome profile, Claude `vm_bundles`, `/private/var`.
- Binaries of tools in use, such as `~/go/bin/mcp-grafana` (the Grafana MCP server).

## Still ask

- Personal photos, videos and documents that aren't work recordings.
