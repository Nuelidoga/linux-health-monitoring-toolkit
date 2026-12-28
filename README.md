# Linux Server Health Monitoring and Administration Toolkit

A Bash-based Linux system administration and monitoring toolkit developed in an Ubuntu environment running on WSL2. It demonstrates resource monitoring, routine server health checks, and practical automation.

This project demonstrates practical Linux system administration, resource monitoring, service checks, file permissions, Bash scripting, and Git version control.

## Project Objectives

The goal was to build a collection of reusable Bash scripts that automate basic Linux health checks and generate reports about system resources and configuration.

## Technologies Used

- Ubuntu Linux 26.04.1 LTS (WSL2)
- Bash scripting
- Git
- GitHub
- Linux utilities: `top`, `free`, `df`, `systemctl`, `awk`, `grep`

## Project Features

The toolkit includes five monitoring and administration checks:

1. **System Information:** Collects basic system information.
2. **Resource Monitoring:** Checks memory, disk and process information.
3. **CPU Monitoring:** Estimates CPU usage and reports whether it crosses the configured 80% threshold.
4. **Service Monitoring:** Checks the status of the Cron service.
5. **Permission Monitoring:** Inspects selected file permissions.

A master script, `health-check.sh`, coordinates the checks and produces a consolidated health report.

## Project Structure

```text
devops-training2/
├── config2/
│   └── app.config
├── projects2/
│   └── project1.txt
├── scripts2/
│   ├── backup.sh
│   ├── cpu-check.sh
│   ├── health-check.sh
│   ├── monitor.sh
│   ├── permission-check.sh
│   ├── service-check.sh
│   └── system-info.sh
└── .gitignore
```

## How to Run

Clone the repository:

```bash
git clone https://github.com/Nuelidoga/linux-health-monitoring-toolkit.git
```

Navigate into the project:

```bash
cd linux-health-monitoring-toolkit
```

Make the scripts executable:

```bash
chmod +x scripts2/*.sh
```

Run the main health check:

```bash
./scripts2/health-check.sh
```

The generated reports are stored in the `reports/` directory.

## Sample Monitoring Results

During testing in my WSL2 Ubuntu environment, the toolkit reported:

- Available memory: approximately 93%
- Disk usage: approximately 1%
- CPU usage: varied depending on system activity
- Cron service: active
- Selected file permissions: successfully inspected

These are sample results from my learning environment, not fixed performance benchmarks.

## Key Skills Demonstrated

- Linux command-line administration
- Bash scripting and automation
- CPU, memory and disk monitoring
- Linux service management
- File permissions and ownership
- Git branching, merging and commits
- GitHub repository management
- Project documentation

## Limitations and Future Improvements

This project is an educational lab, not a production monitoring platform.

Potential improvements include:

- Schedule automated checks using Cron.
- Improve error handling and exit-code reporting.
- Add configurable monitoring thresholds.
- Improve CPU monitoring portability across Linux distributions.
- Add automated testing.
- Integrate alert notifications.

## Learning Environment

Developed and tested using Ubuntu 26.04.1 LTS on Windows Subsystem for Linux (WSL2).

## Author

**Emmanuel Idoga**

GitHub: [Nuelidoga](https://github.com/Nuelidoga)
