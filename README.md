# Nginx Log Analyzer

A simple command-line tool written in **Bash** to analyze **Nginx access logs** and extract useful insights such as top IP addresses, requested paths, HTTP methods, and status codes.

## Features

- Count total requests
- Identify top IP addresses making requests
- Find most requested URLs
- Show HTTP status code distribution
- Analyze HTTP request methods (GET, POST, etc.)
- Display most common user agents

## Requirements

- Linux / Unix system
- Bash shell

## Project Structure

```
nginx-log-analyzer
│
├── nginx_log_analyzer.sh
├── access.log
└── README.md
```

## Installation

Clone the repository:

```bash
git clone https://github.com/Ress-0722/nginx-log-analyzer.git
cd nginx-log-analyzer
```

Make the script executable:

```bash
chmod +x nginx_log_analyzer.sh
```

## Usage

Run the script by providing an Nginx log file:

```bash
./nginx_log_analyzer.sh access.log
```

Example:

```bash
./nginx_log_analyzer.sh /var/log/nginx/access.log
```

## Example Output

```
========== Nginx Log Analysis ==========

Total Requests:
1200

Top 5 IP Addresses:
450 192.168.1.1
300 10.0.0.2

Top 5 Requested Paths:
/index.html
/login

Requests by HTTP Method:
GET
POST

========== Analysis Complete ==========
```

## Example Log Format

```
127.0.0.1 - - [10/Mar/2026:10:20:10 +0000] "GET /index.html HTTP/1.1" 200 612 "-" "Mozilla/5.0"
```

## Future Improvements

- Add colored terminal output
- Detect suspicious IP activity
- Generate graphical reports
- Support multiple log formats

## Author

**Reshika Adhikari**

- GitHub: https://github.com/Ress-0722

## License

This project is open-source and available under the MIT License.
