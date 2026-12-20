#!/usr/bin/env bash
# Part 5: Remove services, updates and extra hardening.

# Install a service, see it listening, then remove it
sudo apt install apache2 -y
ss -tulpn | grep :80                       # listening
sudo ufw allow 80/tcp                      # optional: show nmap difference
sudo ufw delete allow 80/tcp
sudo systemctl disable --now apache2
sudo apt purge apache2 -y && sudo apt autoremove -y
ss -tulpn | grep :80                       # no output
systemctl list-unit-files --state=enabled  # review what starts at boot

# Updates and protection
sudo apt update && sudo apt upgrade -y
sudo apt install unattended-upgrades fail2ban auditd -y
sudo systemctl enable --now fail2ban
sudo fail2ban-client status sshd

# Password ageing
sudo chage -M 90 alice
sudo chage -l alice

# Optional: audit score
# sudo apt install lynis -y && sudo lynis audit system
