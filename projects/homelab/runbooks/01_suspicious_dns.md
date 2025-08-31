# Runbook: Suspicious DNS

**Goal:** Investigate and contain suspicious DNS queries (e.g., `.onion`, known-bad).

## Triage
1. Alert received from Suricata or Zeek Notice.
2. Identify source host/IP, user, and process if available (EDR/Wazuh).

## Scope
- Query Kibana: filter on `dns.query` and `source.ip` for last 24h.
- Check related `conn.log` (Zeek) for lateral movement.

## Contain
- Block domain at pfSense DNSBL.
- Quarantine host if confirmed malicious activity.

## Eradicate & Recover
- Remove persistence, patch system, rotate creds if needed.

## Lessons Learned
- Update custom lists and detections. Document indicators.
