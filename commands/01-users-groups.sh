#!/usr/bin/env bash
# Part 1: Users and groups. Run line by line, not as one script.

sudo adduser alice
sudo adduser bob
sudo adduser carol
sudo groupadd developers
sudo usermod -aG developers alice
sudo usermod -aG developers bob

id alice
getent group developers

# Lock, check and unlock an account
sudo usermod -L bob
sudo passwd -S bob          # status shows L
sudo usermod -U bob

# Who has sudo?
getent group sudo

# Account files: why is /etc/shadow root-only?
ls -l /etc/passwd /etc/shadow /etc/group
cat /etc/shadow             # Permission denied
sudo cat /etc/shadow

# Optional cleanup of a test user
# sudo deluser --remove-home testuser
