# Lessons learned

*(Rewrite these in your own words so they reflect what happened to you.)*

1. **Set up SSH key login before disabling passwords.** Otherwise one config change can lock you out of the server.
2. **Take a snapshot before risky changes.** A single typo in a firewall or SSH rule is easy to undo with a snapshot.
3. **Never use `chmod 777`.** Give access to a specific group with `chown` and `770`/`750` instead of everyone.
4. **Setgid on shared directories beats loosening permissions.** New files inherit the group, so teamwork works without opening access to others.
5. **Fewer listening services means a smaller attack surface.** Removing Apache closed port 80 completely, which `ss` and `nmap` confirmed.
6. **Allow SSH in the firewall before enabling it.** Default-deny is powerful but will cut off your session if SSH is not allowed first.
7. **Hardening is layered.** SSH settings, the firewall, updates and fail2ban each cover different risks, so no single control is enough.
8. **Always verify.** Check each change with a command (`sshd -T`, `ufw status`, `nmap`, `ss`) and keep the output as evidence.
