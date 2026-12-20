#!/usr/bin/env bash
# Part 3: SSH hardening.
# !! Take a VM snapshot first. Keep your current SSH session open while testing. !!

# --- On your PC (host) ---
# ssh-keygen -t ed25519
# ssh-copy-id alice@<vm-ip>
# ssh alice@<vm-ip>            # confirm key login works BEFORE continuing

# --- On the VM ---
# Settings BEFORE hardening
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication|maxauthtries'

# Create the drop-in (contents are in configs/99-hardening.conf)
sudo nano /etc/ssh/sshd_config.d/99-hardening.conf

sudo sshd -t                   # syntax check: no output = OK
sudo systemctl restart ssh

# Settings AFTER hardening
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication|maxauthtries'

# --- From your PC, in a NEW terminal ---
# ssh root@<vm-ip>             # refused
# ssh -o PubkeyAuthentication=no alice@<vm-ip>   # refused (password login off)
# ssh alice@<vm-ip>            # still works with the key
