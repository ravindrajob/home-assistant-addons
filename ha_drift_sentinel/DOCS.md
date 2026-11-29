# HA Drift Sentinel Add-on

Sovereign Golden State anti-drift engine for Home Assistant, Zigbee2MQTT, and Matter Bridges (`:9418/metrics` & `:9418/healthz`).

## Quick Setup

1. Install and start the add-on: on first launch it automatically copies a ready-to-edit Golden State template to `/addon_configs/ha_drift_sentinel/ha_drift_sentinel.yaml` pre-configured for `http://supervisor/core` (`SUPERVISOR_TOKEN` auto-injected).
2. Edit your invariants (decoupled switches, expected states, allowed Zigbee IEEE or Matter Fabric IDs).
3. Scrape `http://<addon-host>:9418/metrics` from Prometheus and optionally set `auto_heal: true` once verified.

## Documentation

- Upstream source & Prometheus alerts: https://github.com/ravindrajob/ha-drift-sentinel
- Technical write-up: https://blog.ravindra-job.fr/iot/sentinelle-souveraine-anti-derive-domotique-matter-zigbee-aqara/
