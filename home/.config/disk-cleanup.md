# Disk cleanup preferences

Patterns learned from past `/mk:disk-cleanup` runs. The user cleans aggressively: when an item regenerates or is old work, the default is **delete**.

## Delete

- **Every regenerable cache, at any size.** Go build and module caches, golangci-lint, npm, pnpm, uv, Terraform plugins, Terragrunt, `~/.cache/gh`, old Playwright builds, app updater zips (Linear, NordVPN), debug logs such as `firebase-debug.log`. Also `.mypy_cache`, `cdk.out` and Swift `.build` folders in `~/code`, when git tracks nothing in them and nothing changed in the last hour. `git check-ignore` misses `.mypy_cache`, because mypy puts its ignore file inside the folder.
- **Every pnpm store.** `pnpm store prune` only covers the store of the pnpm version that runs it, so prune once per major version (`~/Library/pnpm/store/v10`, `v11`). It was 24 GB in v10 once.
- **Old versions of tools and unused installers.** Node versions in Volta other than its default, old Claude CLI versions, a stalled Docker update (`~/Library/Application Support/com.docker.install`).
- **uv cache, even while `uv run` jobs are running.** Asked once (2026-12); the user said to prune anyway rather than wait.
- **All unused Docker data, including named local dev database volumes** (`user-local_*` and the like). Resetting a local stack to an empty database is fine.
- **Generated experiment output.** Eval and labeling traces (data-lab `private/data/**/traces.jsonl`, ~9 GB), trained model checkpoints and outputs (savi-sage `model.safetensors`).
- **Claude Code transcripts of archived sessions,** at any age, using the command's `prune-transcripts.py`.
- **Worktrees of merged PRs, at any age.** Run `savi git gc <worktree path>` on each one, which also deletes its branch. First check that HEAD is the merged PR's head commit, that no process or unarchived session uses the worktree, and that its gitignored files (`private/`, `docs/local/`) hold nothing unique. Don't run gc on every repo at once: it counts a new branch with no commits as merged.
- **Stale worktrees, whatever their PR state or uncommitted changes.** Last commit over 30 days ago in any repo; in data-lab, anything not touched today. Keep worktrees of work in progress, which the user names (for example the text protection studies). Keep local branches. A worktree with a detached HEAD has no branch, so check that a branch contains its commit before removing it.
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
