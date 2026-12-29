# AGENTS.md

- Use English for code and documentation.
- Keep code comments to a minimum.
- Keep rules and decisions in `AGENTS.md`, not in the code.
- Security checks: follow the permission rules defined in `opencode.json`.
- All commits and pull requests created with AI assistance must include `Assisted-by: OpenCode (Big Pickle)` in the commit message and have the `ai-assisted` label on the pull request.
- Data collection must be limited to aggregate system health information.
- Do not collect per-user or per-command information.
- Kali Linux is the primary target distribution.
- If `inxi` is missing, report that it is unavailable and continue without installing it.
- Use `vmstat` for aggregate system activity instead of `w` and `ps aux`.
- Do not change the user's current shell or working directory when the script finishes.
