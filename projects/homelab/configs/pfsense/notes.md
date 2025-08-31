# pfSense Notes (Sanitized)

## VLANs
- VLAN 10: K8s/Apps (10.10.10.0/24)
- VLAN 20: Monitoring (10.10.20.0/24)
- VLAN 30: Workstations (10.10.30.0/24)

## Firewall Rules (examples)
- Allow VLAN 30 -> VLAN 10: 443 only (to Ingress)
- Block VLAN 30 -> VLAN 20 (deny lateral to monitoring)
- Allow VLAN 10 -> Internet: egress only to package repos, container registries
- DNS to pfSense resolver from all VLANs; enable DNSBL/sinkhole for malicious domains

## VPN
- WireGuard remote access (MFA).

## IDS/IPS Mirror
- SPAN/mirror port or port group feeding Suricata sensor interface.
