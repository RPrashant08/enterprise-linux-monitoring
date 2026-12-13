# Enterprise Linux Server Monitoring & Auto-Healing System

## 1. Project Overview

A Linux server monitoring and automated service recovery project
built on CentOS Stream 9 using Oracle VirtualBox.

The project monitors CPU, RAM and disk utilization using
Node Exporter, Prometheus and Grafana.

It also uses Bash scripting and systemd to monitor the Nginx
web service and attempt automatic recovery when it stops.

## 2. Technologies Used

- CentOS Stream 9
- Linux Administration
- Bash Shell Scripting
- Nginx
- systemd
- Podman
- Node Exporter
- Prometheus
- Grafana
- Git and GitHub

## 3. Key Features

1. CPU utilization monitoring.
2. RAM utilization monitoring.
3. Disk utilization monitoring.
4. Nginx service health checking.
5. Automatic Nginx restart when the service is inactive.
6. Scheduled recovery checks using a systemd timer.
7. Grafana dashboard for system metrics.
8. Logging of Nginx health and recovery results.

## 4. Monitoring Architecture

Node Exporter -> Prometheus -> Grafana

Node Exporter exposes Linux system metrics.
Prometheus collects and stores those metrics.
Grafana displays them in a monitoring dashboard.

## 5. Auto-Healing Workflow

1. A systemd timer triggers the auto-healing service.
2. The Bash script checks the Nginx service status.
3. If Nginx is inactive, the script attempts a restart.
4. The script records the result in a log file.

## 6. Grafana Dashboard

The dashboard contains three panels:

- CPU Utilization (%)
- RAM Utilization (%)
- Disk Utilization (%)

## 7. Project Structure

enterprise-linux-monitoring/
├── scripts/
│   ├── auto_heal.sh
│   └── system_monitor.sh
├── systemd/
│   ├── auto-heal.service
│   └── auto-heal.timer
├── docs/
└── README.md

## 8. Environment

Operating System: CentOS Stream 9
Virtualization: Oracle VirtualBox

## 9. Learning Outcomes

- Linux server administration
- Bash scripting
- Linux service management
- systemd services and timers
- Server monitoring
- Prometheus and Grafana integration
- Automated service recovery

## 10. Project Purpose

To demonstrate practical Linux administration,
server monitoring, troubleshooting and automated
service recovery skills relevant to Cloud and DevOps roles.
