# Shell Environment

My default shell on Windows is **Git Bash** (MINGW64), not cmd or PowerShell.

When running terminal commands in any session, use bash-compatible syntax:

- Use `&&` to chain commands sequentially. Do NOT use `&` alone — bash treats it as backgrounding and will run commands in parallel, which causes race conditions (e.g. git index lock contention).
- Use single quotes `'...'` around commit messages and other strings that contain double quotes, rather than escaping with backslashes.
- Use Unix-style commands: `rm`, `ls`, `cat`, `mv`, `cp`. Avoid `del`, `dir`, `type`, `move`, `copy`.
- Avoid Windows reserved device redirects like `2>nul` — bash treats `nul` as a regular filename and will create an actual file called `nul` in the working directory. Use `2>/dev/null` instead.
- Path separators: forward slashes work fine in Git Bash even for Windows paths. Both `c:/Users/...` and `c:\Users\...` are accepted, but forward slashes are safer in command strings to avoid escape issues.
- For multi-line scripts, prefer writing a `.sh` file and executing it over inline `bash -c "..."` with complex quoting.

The system_information block in the system prompt may report `Shell: cmd` — that is incorrect for my setup. Trust this rule over that block.
