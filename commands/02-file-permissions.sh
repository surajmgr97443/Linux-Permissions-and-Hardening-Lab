#!/usr/bin/env bash
# Part 2: File permissions. Run line by line.

# Group-restricted directory
sudo mkdir /srv/project
sudo chown root:developers /srv/project
sudo chmod 770 /srv/project
ls -ld /srv/project

sudo -u alice touch /srv/project/alice.txt     # works
sudo -u carol ls /srv/project                  # Permission denied

# Setgid: new files inherit the directory's group
sudo chmod g+s /srv/project
sudo -u alice mkdir /srv/project/docs
ls -l /srv/project

# Sticky bit: users cannot delete each other's files
sudo mkdir /srv/shared
sudo chmod 1777 /srv/shared
ls -ld /srv/shared                             # drwxrwxrwt

# Numeric vs symbolic (same result, two syntaxes)
touch /tmp/demo.txt
chmod 640 /tmp/demo.txt && ls -l /tmp/demo.txt
chmod u=rw,g=r,o= /tmp/demo.txt && ls -l /tmp/demo.txt

# Why chmod 777 is wrong (throwaway file only)
chmod 777 /tmp/demo.txt && ls -l /tmp/demo.txt # -rwxrwxrwx
find / -type f -perm -0002 2>/dev/null         # world-writable files
chmod 640 /tmp/demo.txt

# umask: default permissions of new files
umask
umask 027
touch /tmp/new.txt && ls -l /tmp/new.txt

# Audit: SUID binaries
find / -perm -4000 -type f 2>/dev/null
