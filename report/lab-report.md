# Linux Permissions and Hardening Lab: Report

**Name:** *(your name)*  
**Date:** *(date)*  
**Course / Project:** Project 05, Linux Permissions and Hardening Lab

## 1. Environment

| Item | Value |
|---|---|
| Guest OS | Ubuntu Server 24.04 LTS *(edit)* |
| Hypervisor | VirtualBox / VMware *(edit)* |
| Network mode | Host-only / Bridged *(edit)* |
| VM IP address | *(edit)* |
| Snapshot taken | Yes, before SSH and firewall changes |

## 2. Objective

Practise Linux users, groups and file permissions, then harden a basic server by securing SSH, enabling a firewall, removing unneeded services and applying updates. Document every command with its result.

## 3. Method and results

Each task lists the command, the result and a one-line explanation. Screenshots are in [`../screenshots`](../screenshots).

### 3.1 Users and groups

| Task | Command | Result | Explanation |
|---|---|---|---|
| Create users | `sudo adduser alice` (also bob, carol) | *(paste output)* | Each user gets a UID, a private group and a home directory. |
| Create group and add members | `sudo groupadd developers` then `sudo usermod -aG developers alice` | *(paste output)* | `-aG` appends; without `-a` existing groups would be replaced. |
| Verify membership | `id alice`, `getent group developers` | ![](../screenshots/01-id-alice.png) | Shows alice and bob are in `developers`. |
| Lock and unlock | `sudo usermod -L bob`, `sudo passwd -S bob` | ![](../screenshots/02-bob-locked.png) | Status `L` means the password is locked, so bob cannot log in with a password. |
| Account files | `ls -l /etc/passwd /etc/shadow /etc/group`, `cat /etc/shadow` | ![](../screenshots/03-shadow-denied.png) | `/etc/passwd` and `/etc/group` are world-readable. `/etc/shadow` holds password hashes, so it is root-only (`640 root:shadow`). |

### 3.2 File permissions

| Task | Command | Result | Explanation |
|---|---|---|---|
| Group-only directory | `sudo chown root:developers /srv/project && sudo chmod 770 /srv/project` | ![](../screenshots/04-project-perms.png) | Owner and group have full access; others have none. |
| Access test | `sudo -u carol ls /srv/project` | ![](../screenshots/05-carol-denied.png) | carol is not in `developers`, so she is denied. |
| Setgid | `sudo chmod g+s /srv/project` | ![](../screenshots/06-setgid.png) | New files inherit the group `developers`, so collaboration works without loosening permissions. |
| Sticky bit | `sudo chmod 1777 /srv/shared` | ![](../screenshots/07-sticky-bit.png) | The `t` flag stops users deleting each other's files in a shared directory. |
| Numeric vs symbolic | `chmod 640 f`, `chmod u=rw,g=r,o= f` | *(paste output)* | Two syntaxes, same permissions. |
| Why not 777 | `chmod 777 /tmp/demo.txt`, `find / -type f -perm -0002` | ![](../screenshots/08-chmod-777-demo.png) | 777 lets anyone read, modify and run the file, which breaks least privilege. Use a specific group instead. |
| umask | `umask`, `umask 027` | ![](../screenshots/09-umask.png) | umask removes bits from default permissions. 027 makes new files `640` (group read, others none). |
| SUID audit | `find / -perm -4000 -type f` | ![](../screenshots/10-suid-find.png) | SUID binaries run as their owner (often root), so each one is a potential privilege-escalation target. |

### 3.3 SSH hardening

Key login was set up and tested **before** password login was disabled.

| Setting | Before | After |
|---|---|---|
| `PermitRootLogin` | prohibit-password | no |
| `PasswordAuthentication` | yes | no |
| `MaxAuthTries` | 6 | 3 |
| `AllowUsers` | not set | alice |

- Before: ![](../screenshots/11-sshd-before.png)
- After: ![](../screenshots/12-sshd-after.png)
- Root and password logins refused: ![](../screenshots/13-ssh-refused.png)
- Key login still works: ![](../screenshots/14-ssh-key-ok.png)

**Explanation:** a drop-in file in `/etc/ssh/sshd_config.d/` keeps the change separate from the package default config. `sshd -t` checks syntax before restart, and a second terminal was kept open to avoid lock-out. The config is in [`../configs/99-hardening.conf`](../configs/99-hardening.conf).

### 3.4 Firewall (UFW)

| Step | Command | Result |
|---|---|---|
| Scan before | `nmap <vm-ip>` | ![](../screenshots/15-nmap-before.png) |
| Policy and rules | `sudo ufw default deny incoming`, `sudo ufw allow 22/tcp`, `sudo ufw enable` | ![](../screenshots/16-ufw-status.png) |
| Scan after | `nmap <vm-ip>` | ![](../screenshots/17-nmap-after.png) |

**Explanation:** default-deny means only explicitly allowed traffic gets in. SSH was allowed **before** enabling the firewall to avoid lock-out. After enabling, the scan shows only port 22.

### 3.5 Services, updates and extras

| Task | Command | Result | Explanation |
|---|---|---|---|
| Remove a service | `sudo systemctl disable --now apache2`, `sudo apt purge apache2 -y` | ![](../screenshots/18-ss-before-after.png) | Port 80 was listening, then gone. Fewer listening services means a smaller attack surface. |
| Review boot services | `systemctl list-unit-files --state=enabled` | *(paste output)* | Anything unneeded that starts at boot can be disabled. |
| Updates | `sudo apt update && sudo apt upgrade -y` | *(paste output)* | Patches known vulnerabilities. |
| Brute-force protection | `sudo apt install fail2ban -y`, `sudo fail2ban-client status sshd` | ![](../screenshots/19-fail2ban.png) | Bans IPs after repeated failed logins. |
| Password ageing | `sudo chage -M 90 alice`, `sudo chage -l alice` | ![](../screenshots/20-chage.png) | Forces a password change every 90 days. |

## 4. Before and after summary

| Area | Before | After |
|---|---|---|
| SSH root login | prohibit-password | disabled |
| SSH password login | enabled | disabled (keys only) |
| SSH attempts per connection | 6 | 3 |
| Firewall | inactive | active, default deny incoming, 22/tcp allowed |
| Exposed ports | 22 | 22 only (80 removed) |
| Brute-force protection | none | fail2ban active |

## 5. Problems and fixes

*(Be honest and specific. Examples to replace with your own:)*

- *Problem:* *e.g. SSH refused my key after hardening.* *Fix:* *e.g. `AllowUsers` listed the wrong username; corrected it and restarted `ssh`.*
- *Problem:* *e.g. `Permission denied` running `apt`.* *Fix:* *forgot `sudo`.*

## 6. Conclusion

This lab showed that access is controlled in layers. Permissions and groups apply **least privilege** to files; SSH settings, the firewall, service removal, updates and fail2ban each close a different gap, which is **defence in depth**. Next steps would be: enable `auditd` rules, run a Lynis audit and track the hardening index, set up automatic security updates, and add two-factor authentication for SSH.

See also: [`lessons-learned.md`](lessons-learned.md).
