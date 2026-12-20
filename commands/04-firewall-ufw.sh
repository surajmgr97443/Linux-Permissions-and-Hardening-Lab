#!/usr/bin/env bash
# Part 4: Firewall with UFW. Allow SSH BEFORE enabling.

# From your PC: scan before
# nmap <vm-ip>

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp          # or: sudo ufw limit 22/tcp (rate-limits brute force)
sudo ufw enable
sudo ufw status verbose

# From your PC: scan after
# nmap <vm-ip>
