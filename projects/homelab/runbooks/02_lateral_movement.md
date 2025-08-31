# Runbook: Suspected Lateral Movement

**Signals:** Multiple SMB/RDP auth attempts, connections from workstation to multiple internal hosts.

## Queries
- Zeek `conn.log` pivot by `service` in {smb, rdp}.
- Wazuh Windows Security events (4624/4625) spikes.

## Response
- Isolate suspected workstation.
- Reset compromised credentials, review admin group membership.
- Search for tools (PsExec, WMI, RDP) and artifacts.
