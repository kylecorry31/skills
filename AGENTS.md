# Local plugin updates

Keep the current plugin version for local updates. Bump it only for a release or when explicitly requested.

- **Codex** — Run `codex plugin add kylecorry31-skills@kylecorry31` from this repository. Verify the installed skills with `diff -qr skills ~/.codex/plugins/cache/kylecorry31/kylecorry31-skills/local/skills`.
- **Claude Code** — The local marketplace reads directly from this repository. No reinstall is needed. Run `/reload-plugins` in Claude Code or start a new session to pick up changes. To verify the source, check the plugin's `readFromFolder` in `claude plugin list --json`. The versioned cache can be stale.
