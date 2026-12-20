# Screenshot checklist

Save each screenshot in this folder with the file name below, then the report links to them.
Make sure the command and its output are both visible, and crop out anything private.

| # | File name | What it must show |
|---|---|---|
| 1 | `01-id-alice.png` | `id alice` and `getent group developers` |
| 2 | `02-bob-locked.png` | `sudo passwd -S bob` showing `L` |
| 3 | `03-shadow-denied.png` | `cat /etc/shadow` denied, then allowed with `sudo` |
| 4 | `04-project-perms.png` | `ls -ld /srv/project` (`drwxrwx---`) |
| 5 | `05-carol-denied.png` | carol getting "Permission denied" |
| 6 | `06-setgid.png` | new item in `/srv/project` owned by group `developers` |
| 7 | `07-sticky-bit.png` | `ls -ld /srv/shared` showing `t` |
| 8 | `08-chmod-777-demo.png` | `777` vs `640` on `/tmp/demo.txt`, plus the world-writable `find` |
| 9 | `09-umask.png` | `umask`, `umask 027`, and a new file's permissions |
| 10 | `10-suid-find.png` | SUID audit output |
| 11 | `11-sshd-before.png` | `sshd -T` settings before hardening |
| 12 | `12-sshd-after.png` | `sshd -T` settings after hardening |
| 13 | `13-ssh-refused.png` | root login and password login refused |
| 14 | `14-ssh-key-ok.png` | key login for `alice` still works |
| 15 | `15-nmap-before.png` | `nmap` before the firewall |
| 16 | `16-ufw-status.png` | `sudo ufw status verbose` |
| 17 | `17-nmap-after.png` | `nmap` after the firewall |
| 18 | `18-ss-before-after.png` | `ss -tulpn` with port 80 listening, then gone |
| 19 | `19-fail2ban.png` | `fail2ban-client status sshd` |
| 20 | `20-chage.png` | `sudo chage -l alice` |
