# Runbook: Excessive Failed Logons

**Detection:** Spike in 4625 events from a single source or on a single target.

## Steps
1. Confirm time window and volume in Kibana/Grafana.
2. Check source IP reputation and geolocation.
3. Enforce account lockout policy; require password reset if needed.
4. Add blocks at pfSense if external.
