# NOC Log & Network Checker

CLI utilities for quick log error triage, ICMP reachability, and HTTP health checks.

## Scripts

- `check_log.sh` — Bash version (`grep`, `ping`, `curl`)
- `noc_check` — Python 3 CLI version (`argparse`, `subprocess`, `urllib`)

## Usage

Bash:
```bash
./check_log.sh [path_to_log] [target_ip] [target_url]
./noc_check --log app.log --ip 1.1.1.1 --url [https://example.com(https://example.com)
Exit codes 
0 - OK
1 - Alert ( errors found , ping down , or HTTP !=200)
2 - Log file not found
