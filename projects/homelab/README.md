# 🏠 Home Lab: Secure, Observable, Automatable

## Goals
- Practice hardening and blue-team workflows, build detections, and automate repeatable setups.

## Topology
- **Hypervisor:** Proxmox
- **Edge:** pfSense (VLANs, DNS, DHCP, VPN)
- **Cluster:** Kubernetes (Ingress, GitOps)
- **Observability:** ELK Stack, Prometheus/Grafana
- **Security:** Suricata IDS, Zeek, Wazuh, Sysmon (Windows test VM)

## Network Diagram
```mermaid
flowchart LR
Internet -->|WAN| pfSense -->|VLAN 10| K8s[Kubernetes Cluster]
pfSense -->|VLAN 20| Monitoring[ELK + Grafana]
pfSense -->|VLAN 30| Workstations
```

## Hardening & Controls
- CIS-aligned baselines where possible  
- Network segmentation (VLANs), egress allow-lists, DNS sinkhole  
- Endpoint: Sysmon + Wazuh, scheduled patching  
- Detections: Suricata rules + Zeek logs → ELK dashboards

## Automation
- IaC: Ansible for hosts; Helm/Kustomize for apps  
- Backups: Proxmox + Restic; monthly test restores

## Evidence & Results
- Screenshots in `assets/` (dashboards, Suricata alerts, Zeek flows)
- Config samples in `configs/` (sanitized)
- Runbooks in `runbooks/` (IR drills)

## Highlights (as if complete)
- Suricata alerting on TOR exit list and suspicious DNS domains; events indexed in Elasticsearch via Filebeat/Elastic-Agent.
- Zeek generating `conn.log`, `dns.log`, and `http.log` with custom notices for blocked domains.
- Wazuh collecting Sysmon and Windows Security logs; custom rule flags suspicious PowerShell execution.
- Kibana dashboard shows traffic by VLAN, alert types, and top talkers; Grafana charts node health.

## Next Steps
- Add threat emulation (Atomic Red Team) and custom detection rules.
- Publish anonymized PCAP/replay notes for labs.
