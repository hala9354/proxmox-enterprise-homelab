# Proxmox Enterprise Home-Lab & IT-Infrastruktur

Dieses Projekt zeigt den Aufbau und die Verwaltung einer kleinen Unternehmens-IT-Infrastruktur auf Basis von **Proxmox VE**. Ziel ist es, praktische Kenntnisse in den Bereichen **Netzwerktechnik, Systemadministration, IT-Sicherheit und Automatisierung** zu demonstrieren.

## Netzwerk-Topologie

![Netzwerk-Topologie](docs/netzwerk-topologie.png)

## Architektur & Komponenten

* **Virtualisierung:** Proxmox VE Host (`192.168.10.2`)
* **Firewall & Routing:** pfSense Firewall (`192.168.1.1`) mit VLAN-Segmentierung
* **VLAN 10 (Server-Netz – `192.168.10.0/24`):**
  * **Windows Server 2022 (`192.168.10.10`):** Active Directory Domain Services (AD DS), DNS, DHCP und Gruppenrichtlinien (GPO)
  * **Ubuntu Linux Server (`192.168.10.20`):** Hosting meiner [IT-Helpdesk Web-Anwendung](https://github.com) (Python/Flask/SQLite) sowie Python-Monitoring
* **VLAN 20 (Client-Netz – `192.168.20.0/24`):** Windows 11 Arbeitsstation (`192.168.20.10`, Domain-Join)
* **VLAN 30 (Management & Backup – `192.168.30.0/24`):** Proxmox Backup / NAS (`192.168.30.10`)

## Automatisierungs-Skripte (`/scripts`)

1. **`create-ad-users.ps1` (PowerShell):** Automatische Erstellung von Benutzerkonten im Active Directory.
2. **`server-monitor.py` (Python):** Überwacht die Erreichbarkeit (Ports) der Server und schreibt ein Logfile (`monitor.log`).
3. **`backup-helpdesk.sh` (Bash):** Tägliches automatisches Backup der Helpdesk-Datenbank mit Bereinigung alter Backups (> 7 Tage).

## Technologien

`Proxmox VE` • `Windows Server` • `Active Directory` • `Linux (Ubuntu)` • `VLAN` • `pfSense` • `PowerShell` • `Python` • `Bash`
