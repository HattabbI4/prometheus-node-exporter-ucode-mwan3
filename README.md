# MWAN3 ucode Prometheus Collector for OpenWrt

This repository provides a ucode-based Prometheus collector for MWAN3, compatible with `prometheus-node-exporter-ucode` on OpenWrt 23.x and 24.x.

The collector exposes key MWAN3 metrics, including interface states, uptime, scores, host-tracking, and policy distribution.

## Features

### Interface Metrics
- `mwan3_interface_online` — Interface online state (1/0)
- `mwan3_interface_uptime` — Uptime in seconds
- `mwan3_interface_score` — MWAN3 score
- `mwan3_interface_lost` — Lost ping count

### Track_IP Metrics
- `mwan3_track_ip_status` — 1 = up, 0 = down, 2 = skipped
- `mwan3_track_ip_latency` — Ping latency (ms)
- `mwan3_track_ip_packetloss` — Packet loss (%)

### Policy Metrics
- `mwan3_policy_percent{policy,iface}` — Weight of interface inside MWAN3 policy

## Installation

### 1. Install the collector file

Place the file:

```
/usr/share/ucode/node-exporter/lib/mwan3.uc
```

Set permissions:

```sh
chmod 644 /usr/share/ucode/node-exporter/lib/mwan3.uc
```

### 2. Restart exporter

```sh
/etc/init.d/prometheus-node-exporter-ucode restart
```

## Verification

```sh
curl -s http://<router-ip>:9100/metrics | grep mwan3
```
Example output:

```
mwan3_interface_online{iface="wan"} 1
mwan3_track_ip_latency{iface="wan",ip="1.1.1.1"} 0
mwan3_policy_percent{policy="wan_priority",iface="wan"} 100
```

## Notes

This collector was created with the assistance of AI (ChatGPT).
Pull requests and improvements are welcome.
