# 04 - Bash Scripting

## What I did

I wrote small Bash scripts, each one teaching one idea. The last one joins them all into a real health check.

| Script | Idea | What it does |
|--------|------|--------------|
| `greet.sh` | Variables | Prints a greeting, the date and the folder |
| `check_file.sh` | `if` | Says if a file exists or is missing |
| `check_sites.sh` | `for` loop | Checks the status of 3 websites |
| `check_one.sh` | Arguments | Checks one website given on the command line |
| `health_check.sh` | All together | Prints OK or FAIL for a website |
| `log_health.sh` | Logging | Writes the health result with the time into a log file |

I also scheduled `log_health.sh` with cron to run every minute for a test, saw the log fill up by itself, and then removed the job.

## Why it matters

DevOps is about automating boring jobs: health checks, backups and cleanup. Scripts do the same job the same way every time, and cron runs them without me.

## Key ideas

| Idea | Example |
|------|---------|
| Shebang, first line | `#!/bin/bash` |
| Variable | `NAME="Dakshina"` then `$NAME` |
| Run a command and keep its answer | `$(date)` |
| Condition | `if [ -f "$FILE" ]; then ... fi` |
| Loop | `for SITE in a b c; do ... done` |
| Argument | `$1` is the first word after the script name |
| Add to a log | `echo "text" >> file.log` |
| Cron schedule | `*/5 * * * *` is every 5 minutes |

## What I learned

- A script runs from the folder I am standing in. If it says "file not found", I check `pwd` first.
- `curl` does not follow redirects by default. A health check needs `-L`, or a working site can look like a failure.
- Cron has no screen and no folder. A scheduled script needs full paths and a log file.
- Test jobs must be removed after the test, so they do not run forever.
- A health check is only as smart as the rule I give it.
