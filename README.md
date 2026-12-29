# ai-mini-linux

A simple Bash script (`script.sh`) that prints a local Linux system overview. It is intended for CS26 classmates and students, with **Kali Linux** as the primary target distribution.

The script is read-only: it never installs packages or changes system settings.

## What it shows

When run, `script.sh` clears the terminal and prints:

1. A welcome banner.
2. Kernel and machine information (`uname -a`).
3. CPU model (`lscpu`, filtered with `grep` and `sed`).
4. Memory usage (`free -h`, showing used and total RAM).
5. Detailed hardware/system information (`inxi -F`), **only if `inxi` is already installed**. If `inxi` is missing, the script prints `inxi is unavailable.` and continues without installing anything.
6. Disk space usage (`df -h`).
7. Aggregate system activity (`vmstat`).
8. Uptime and load average (`uptime`).
9. Failed systemd services/units (`systemctl --failed`).

Most section headings are in Swedish, with a few in English.

## Requirements

- Linux with Bash (Kali Linux recommended)
- Standard utilities: `clear`, `uname`, `lscpu`, `grep`, `sed`, `free`, `df`
- `procps` tools: `vmstat`, `uptime`, `free`
- `systemd` (`systemctl`) for failed-service reporting
- Optional: `inxi` (not required; the script skips it gracefully if absent)

Run the script as a regular user — `sudo` is neither needed nor recommended. It only prints to the local terminal and does not send data anywhere.

## Usage

Run it with Bash (no executable permission needed):

```bash
bash script.sh
```

Or make it executable and run it directly:

```bash
chmod +x script.sh
./script.sh
```

Run it normally rather than sourcing it (`. script.sh`), so settings such as `set -o pipefail` do not affect your current shell session. The script itself does not change your working directory or shell.

## Project guidelines

See `AGENTS.md` and `VISION.md` for project rules and goals, including:

- Collecting only aggregate system health information (no per-user or per-command data collection)
- Never installing packages or altering the system
- Keeping the user's shell and working directory unchanged when the script finishes
