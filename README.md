# Host Reachability Checker

Bash script to bulk-check host reachability via ping, logging success/failed status for each target.

## Features

- Reads targets (IPs or hostnames) from a text file
- Sends 4 ping packets per target with a 5-second timeout
- Logs "success" or "failed" for each target based on ping response
- Suppresses ping output for clean, silent execution

## Requirements

- Bash
- ping (pre-installed on most Linux/Unix systems)

## Usage

```bash
chmod +x ping_test.sh
./ping_test.sh
```

The script reads entries from `hosts.txt` (one per line) and appends results to `logs.txt`.

## Input Format

**hosts.txt**
```
8.8.8.8
1.1.1.1
google.com
192.168.1.250
```

## Output Format

**logs.txt**
```
8.8.8.8 success
1.1.1.1 success
google.com success
192.168.1.250 failed
```

## Notes

- `-w 5` sets a total deadline of 5 seconds for the entire ping command (not per packet). Use `-W` instead if you want a per-packet timeout.
- A target is marked "success" if it responds to at least one of the 4 ping packets.

## License

MIT