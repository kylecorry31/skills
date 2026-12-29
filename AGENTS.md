# Local plugin updates

Keep the current plugin version for local updates. Bump it only for a release or when explicitly requested.

- **Codex** — Run `codex plugin add kylecorry31-skills@kylecorry31` from this repository. Verify the installed skills with `diff -qr skills ~/.codex/plugins/cache/kylecorry31/kylecorry31-skills/local/skills`.
- **Claude Code** — The local marketplace reads directly from this repository. No reinstall is needed. Run `/reload-plugins` in Claude Code or start a new session to pick up changes. To verify the source, check the plugin's `readFromFolder` in `claude plugin list --json`. The versioned cache can be stale.

# Skill evals

Cases are in `evals/`. Each one runs with and without the plugin, so the score difference shows what the skill adds. Run a case with `claude plugin eval . --case <name> --max-cost-usd 1 --no-publish`. Keep `--no-publish`, because reports can otherwise be uploaded to claude.ai.

- Cases that call a manual-only skill with `/kylecorry31-skills:<name>` (`interview-*` and `teach-*`) can't be compared with a run without the plugin. Add `--ablation none`.
- Cases with a `scaffold.sh` create sample files. Add `--scaffold`.
- `teach-first-lesson`, `handoff-*`, `bug-investigation`, and `proof-of-concept-set-aside` also need `--allow-tools Write Edit Bash`.
- Shell commands can't change files in the eval sandbox, so a case can't check `git add` or deleted files.
