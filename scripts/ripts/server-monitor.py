import socket
import datetime

# Liste der zu überwachenden Server und Ports
SERVERS = [
    {"name": "Windows Server (AD/DNS)", "ip": "192.168.10.10", "port": 53},
    {"name": "Ubuntu Helpdesk Server", "ip": "192.168.10.20", "port": 5000},
    {"name": "Proxmox Backup / NAS", "ip": "192.168.30.10", "port": 22},
]

LOG_FILE = "monitor.log"

def check_port(ip, port, timeout=3):
    try:
        with socket.create_connection((ip, port), timeout=timeout):
            return True
    except (socket.timeout, ConnectionRefusedError, OSError):
        return False

def run_monitoring():
    zeitstempel = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    print(f"--- Server-Check gestartet: {zeitstempel} ---")

    with open(LOG_FILE, "a", encoding="utf-8") as log:
        for server in SERVERS:
            online = check_port(server["ip"], server["port"])
            status = "ONLINE" if online else "OFFLINE (WARNUNG!)"
            nachricht = f"[{zeitstempel}] {server['name']} ({server['ip']}:{server['port']}) -> {status}"
            
            print(nachricht)
            log.write(nachricht + "\n")

if __name__ == "__main__":
    run_monitoring()
