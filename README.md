# Linux Permissions and Hardening Lab

Hands-on lab in a Linux virtual machine: users, groups and file permissions, then hardening a basic server (SSH, firewall, services, updates).

> **Safety:** all work was done inside a VM with a snapshot taken before changing SSH or firewall settings. Do not run these commands on a computer you cannot afford to break.

## Environment

| Item | Value |
|---|---|
| Guest OS | Ubuntu Server 24.04 LTS *(edit to match yours)* |
| Hypervisor | VirtualBox / VMware *(edit)* |
| Network mode | Host-only / Bridged *(edit)* |
| VM IP | 192.168.56.101 *(edit)* |
| Host OS | Windows / macOS / Linux *(edit)* |

## What this lab covers

1. Users, groups and sudo access
2. File permissions: numeric and symbolic `chmod`, `chown`, setgid, sticky bit, `umask`, SUID and world-writable audits
3. SSH hardening using a drop-in config and key-based login
4. Firewall with UFW, verified with `nmap`
5. Service removal, updates, fail2ban and password ageing

## Repository structure

```
linux-permissions-hardening-lab/
├── README.md                    <- you are here
├── .gitignore                   <- keeps private keys out of Git
├── report/
│   ├── lab-report.md            <- full lab report (commands, results, explanations)
│   └── lessons-learned.md       <- lessons learned list
├── commands/
│   ├── 01-users-groups.sh       <- Part 1 commands
│   ├── 02-file-permissions.sh   <- Part 2 commands
│   ├── 03-ssh-hardening.sh      <- Part 3 commands
│   ├── 04-firewall-ufw.sh       <- Part 4 commands
│   └── 05-services-extras.sh    <- Part 5 commands
├── configs/
│   └── 99-hardening.conf        <- SSH drop-in used in Part 3
└── screenshots/
    ├── README.md                <- screenshot checklist and file names
    └── *.png                    <- your evidence
```

## How to use

The scripts are **step-by-step command lists, not meant to be run in one go**. Copy a few lines at a time into the VM terminal and check the output. In particular, set up SSH key login *before* disabling password login.

## Results at a glance

| Check | Before | After |
|---|---|---|
| `PermitRootLogin` | prohibit-password | **no** |
| `PasswordAuthentication` | yes | **no** |
| `MaxAuthTries` | 6 | **3** |
| Open ports (`nmap`) | 22 (ssh) | 22 only, everything else filtered |
| Extra listening service (Apache, port 80) | listening | removed |
| UFW | inactive | active, default deny incoming |

## Report

Read the full report in [`report/lab-report.md`](report/lab-report.md) and the takeaways in [`report/lessons-learned.md`](report/lessons-learned.md).
