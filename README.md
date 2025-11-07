# 🩺 System Health Check Script

## 📘 Description
This project is a simple *Bash script* that performs a system health check on a Linux machine and logs important details such as:
- Date and time
- System uptime
- CPU load
- Memory usage
- Disk usage
- Top 5 memory-consuming processes
- Status of key services (e.g., nginx, ssh)

All outputs are saved in a file called healthlog.txt with a timestamp.

---

## 🧩 Files
- healthcheck.sh → Main script  
- healthlog.txt → Output log file  

---

## ⚙️ Usage
1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/healthcheck.git
   cd healthcheck
