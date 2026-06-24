# Network Health Check

A Bash-based network diagnostics tool that gathers system information, performs connectivity tests, validates DNS resolution, checks website availability, and generates a detailed report.

This project was built as part of my Linux and networking learning journey to gain hands-on experience with Bash scripting, network troubleshooting, and system administration.

## Features

- Displays system information:
  - Hostname
  - Current User
  - Date and Time

- Displays network information:
  - IP Address
  - Default Gateway
  - DNS Server

- Performs network diagnostics:
  - Internet connectivity test using ICMP (Ping)
  - DNS resolution verification
  - Website availability checks

- Generates a diagnostic report:
  - Displays results in the terminal
  - Saves results to a report file

## Technologies Used

- Bash
- Linux (Ubuntu/WSL)
- Networking Utilities
  - `ping`
  - `ip`
  - `nslookup`
  - `curl`
  - `awk`
  - `grep`

## Project Structure

```text
.
├── network_health_check.sh
├── network_report.txt
└── README.md
```

## How It Works

### System Information

The script collects:

```bash
hostname
whoami
date
```

### Network Information

The script retrieves:

- IP Address
- Default Gateway
- DNS Server

using Linux networking tools such as:

```bash
hostname -I
ip route
cat /etc/resolv.conf
```

### Internet Connectivity Test

The script checks whether the machine can reach Google's public DNS server:

```bash
ping -c 4 8.8.8.8
```

### DNS Resolution Test

The script verifies that domain names can be resolved correctly:

```bash
nslookup google.com
```

### Website Availability Test

The script checks the availability of popular websites using HTTP requests:

```bash
curl -Is https://google.com
curl -Is https://github.com
curl -Is https://amazon.com
```

## Installation

Clone the repository:

```bash
git clone <repository-url>
cd network-health-check
```

Make the script executable:

```bash
chmod +x network_health_check.sh
```

Run the script:

```bash
./network_health_check.sh
```

## Sample Output

```text
=========================================
NETWORK HEALTH CHECK REPORT
=========================================

SERVER INFORMATION
Hostname: Ubuntu
Current User: inioluwa
Date/Time: Tue Jun 24 2026

NETWORK INFORMATION
IP Address: 172.x.x.x
Default Gateway: 172.x.x.1
DNS Server: 10.255.255.254

CONNECTIVITY TESTS
Internet Connectivity: Connected
DNS Resolution: Working

WEBSITE AVAILABILITY
google.com : UP
github.com : UP
amazon.com : UP
```

## Learning Outcomes

Through this project I gained practical experience with:

- Bash scripting
- Linux command-line tools
- Network diagnostics
- DNS resolution
- IP addressing
- Default gateways and routing
- HTTP-based health checks
- Linux process and networking utilities

## Future Improvements

- Add colored terminal output
- Include response time measurements
- Generate timestamped reports
- Export reports as CSV
- Display open ports and listening services
- Add email or Telegram notifications
- Convert the tool into a reusable monitoring utility

## Author

**Inioluwa**

Built while learning Linux, Networking, and DevOps.