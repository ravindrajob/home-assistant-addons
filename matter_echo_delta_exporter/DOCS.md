# Matter Echo Delta Exporter Add-on

Passive Rust kernel BPF exporter (`0` external crates, `< 1 MB`) that detects frozen Matter bridges (`UDP/5540` CASE/MRP) without decrypting payloads.

## Quick Setup

1. Install and start the add-on (starts in unprivileged **Demo Mode** so you can inspect the built-in status dashboard & `/metrics` immediately).
2. For live kernel BPF capture, open the **Configuration** tab:
   - Set `demo_mode: false`.
   - Set `interface` to your host LAN interface (e.g. `eth0` or `end0`) and `bridge_ip` to your Matter bridge IP.
   - Optionally set `auto_discover_prefix` (e.g. `192.0.2.`) to auto-label Matter controllers on your subnet.
3. Click **Open Web UI** (Ingress `:9124`) or scrape `/metrics` with Prometheus. Note: `CAP_NET_RAW` is dropped inside the process right after `SO_ATTACH_FILTER`.

## Documentation

- Upstream source & Grafana dashboard: https://github.com/ravindrajob/matter-echo-delta-exporter
- Technical write-up: https://blog.ravindra-job.fr/iot/supervision-matter-l4-l7-bpf-prometheus-grafana/
