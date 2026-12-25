# Linux EC2 Server Health Monitoring & Automated Recovery

A Bash-based Linux monitoring toolkit built on an Ubuntu AWS EC2 instance.

## Features

- CPU/load monitoring
- RAM and disk usage checks
- Uptime and process monitoring
- Timestamped health reports
- Configurable resource threshold alerts
- Linux service status monitoring
- Controlled Nginx recovery
- Cron-based scheduled monitoring
- Logs and reports
- Bash syntax validation
- ShellCheck validation

## Architecture

AWS EC2 Ubuntu
    |
    v
Bash Monitoring Scripts
    |
    v
Linux System Metrics
    |
    v

Threshold Checks
    |
    v
Alerts and Reports
    |
    v
Cron Scheduler
    |
    v
Controlled Service Recovery

## Run Monitoring

./scripts/run_all_checks.sh

## Recovery Dry Run

./scripts/auto_recovery.sh

## Recovery Execution

sudo ./scripts/auto_recovery.sh --execute

## Configuration

Edit config/thresholds.conf to change alert thresholds.

Edit config/services.conf to change the services monitored.

## Output

reports/ contains health reports.

logs/ contains alert, recovery and cron logs.


## Project Testing

Tested on an AWS EC2 instance running Ubuntu 26.04.1 LTS.

### Monitoring Results

| Metric | Actual Value | Threshold | Status |
|---|---:|---:|---|
| CPU Load | 0.00 | 2.0 | OK |
| Memory Usage | 21% | 80% | OK |
| Disk Usage | 27% | 80% | OK |

### System Information

- **Platform:** AWS EC2
- **Operating System:** Ubuntu 26.04.1 LTS
- **Total Memory:** 1.9 GiB
- **Available Memory:** 1.5 GiB
- **Root Disk Size:** 8.6 GiB
- **Disk Space Available:** 6.4 GiB

### Verified Functionality

- CPU load, memory, and disk usage monitoring
- Configurable threshold validation
- System uptime and hostname collection
- Top CPU and memory process reporting
- Timestamped health report generation
- Monitoring result logging

### Sample Output

```text
OK CPU_LOAD=0.00 threshold=2.0
OK MEMORY_PERCENT=21 threshold=80
OK DISK_PERCENT=27 threshold=80
```

### Test Summary

The monitoring script successfully collected Linux system metrics, compared resource usage against configured thresholds, and generated a timestamped health report and monitoring log.

Service recovery and automated restart functionality will be documented after separate testing.
