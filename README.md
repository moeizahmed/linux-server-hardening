# Linux Server Hardening

Ubuntu-focused security baseline notes and a read-only audit script.

## Areas covered
- Supported OS and patch posture
- SSH configuration review
- Firewall status
- Listening network sockets
- Failed systemd services
- Time synchronization
- Backup and recovery planning

Run the audit as a normal user first. Review any finding before changing a production host.
The script does not alter system configuration.
