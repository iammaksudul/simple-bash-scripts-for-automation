# Simple Bash Scripts for Automation

A collection of production-ready Bash scripts for system administration and automation tasks.

## 🚀 Features

- **System Cleanup**: Automated log rotation and temporary file cleanup
- **System Monitoring**: Real-time health checks with alerting
- **Backup Automation**: Automated backup with compression and retention
- **Error Handling**: Robust error handling and logging
- **Production Ready**: Used in enterprise environments

## 📁 Scripts Overview

### 1. cleanup.sh
Automated system cleanup script that:
- Removes logs older than 30 days
- Cleans temporary files
- Manages package cache
- Backs up critical logs before cleanup

```bash
sudo ./cleanup.sh
```

### 2. monitor.sh
System monitoring script with configurable thresholds:
- CPU usage monitoring (default: 80%)
- Memory usage monitoring (default: 85%)
- Disk usage monitoring (default: 90%)
- Alert system for threshold breaches

```bash
./monitor.sh
```

### 3. backup.sh
Automated backup solution:
- Compresses and archives specified directories
- Automatic retention management
- Backup integrity verification
- Configurable source and destination

```bash
./backup.sh
```

## ⚙️ Configuration

Edit the variables at the top of each script:

```bash
# monitor.sh
CPU_THRESHOLD=80
MEMORY_THRESHOLD=85
DISK_THRESHOLD=90

# backup.sh
BACKUP_SOURCE="/home"
BACKUP_DEST="/backup"
RETENTION_DAYS=7
```

## 🔧 Installation

1. Clone the repository:
```bash
git clone https://github.com/iammaksudul/simple-bash-scripts-for-automation.git
cd simple-bash-scripts-for-automation
```

2. Make scripts executable:
```bash
chmod +x *.sh
```

3. Run scripts:
```bash
./cleanup.sh
./monitor.sh
./backup.sh
```

## 📅 Automation with Cron

Add to crontab for automation:

```bash
# Daily cleanup at 2 AM
0 2 * * * /path/to/cleanup.sh

# Monitor every 5 minutes
*/5 * * * * /path/to/monitor.sh

# Daily backup at 1 AM
0 1 * * * /path/to/backup.sh
```

## 🛡️ Security Features

- Input validation and sanitization
- Secure file permissions
- Comprehensive logging
- Error handling and recovery

## 📊 System Requirements

- Linux/Unix environment
- Bash 4.0 or higher
- Standard Unix utilities (tar, find, df, etc.)
- Appropriate permissions for system operations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📝 License

MIT License - see LICENSE file for details

## 👨‍💻 Author

**Alam** - DevOps Engineer
- GitHub: [@iammaksudul](https://github.com/iammaksudul)
- Email: kh.maksudul.alam.cse@gmail.com

---

*These scripts are battle-tested in production environments and follow DevOps best practices.*
