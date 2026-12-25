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

## Project Screenshots & Execution Evidence

This section documents the actual execution and testing of the Linux Server Health Monitoring & Automated Recovery toolkit on an Ubuntu AWS EC2 instance.

### 1. Individual Health Check

Displays server hostname, operating system, uptime, CPU load, memory, disk usage, and running processes.

![Health Check](docs/screenshots/01-health-check.png)

### 2. Generated Health Report

Demonstrates the timestamped health report generated and saved in the reports directory.

![Generated Health Report](docs/screenshots/02-generated-health-report.png)

### 3. Resource Threshold Alerts

Checks CPU load, memory utilization, and disk usage against configurable thresholds and logs OK or WARNING status.

![Resource Alerts](docs/screenshots/03-resource-alerts.png)

### 4. Linux Service Monitoring

Monitors configured system services and reports their active or inactive status.

![Service Monitoring](docs/screenshots/04-service-monitoring.png)

### 5. Recovery Dry Run

Demonstrates the recovery script in dry-run mode before executing any service restart.

![Recovery Dry Run](docs/screenshots/05-recovery-dry-run.png)

### 6. Automated Service Recovery

Shows the controlled Nginx recovery execution and the successful recovery log.

![Recovery Execution](docs/screenshots/06-recovery-execution.png)

### 7. Complete Monitoring Workflow

Runs health reporting, resource alert checks, and service monitoring through a single script.

![Full Monitoring Workflow](docs/screenshots/07-full-monitoring-workflow.png)

### 8. Cron Scheduling

Demonstrates the cron configuration for periodic monitoring and the status of the cron service.

![Cron Scheduling](docs/screenshots/08-cron-scheduling.png)

### 9. Scheduled Execution Logs

Shows the output recorded in the cron log after scheduled monitoring runs.

![Cron Execution Log](docs/screenshots/09-cron-execution-log.png)

### 10. Bash Script Validation

Documents Bash syntax validation and ShellCheck static analysis performed on the project scripts.

![Script Validation](docs/screenshots/10-script-validation.png)

### 11. Project Structure

Displays the organized configuration, scripts, logs, reports, and documentation folders.

![Project Structure](docs/screenshots/11-project-structure.png)

## Testing Summary

- Health monitoring script executed successfully.
- CPU, memory, and disk threshold checks produced OK results under normal resource usage.
- SSH and Nginx service monitoring reported active services.
- Recovery dry-run mode was verified.
- Nginx recovery execution was tested and logged successfully.
- Cron scheduling was configured and scheduled monitoring output was verified.
- Bash syntax validation was performed.
- ShellCheck static analysis was performed; informational warnings about sourced files remained.
