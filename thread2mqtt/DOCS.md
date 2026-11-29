# Thread2MQTT Add-on

Open-source Rust Thread & Matter debugger and MQTT Discovery bridge with native Home Assistant Ingress UI.

## Quick Setup

1. Install and start the add-on (starts in safe **Demo Mode** with a 6-node mesh so you can open the sidebar UI immediately).
2. For live hardware, open the **Configuration** tab:
   - Set `demo_mode: false`.
   - Point `otbr_rest_url` to your OpenThread Border Router (default `http://core-openthread-border-router:8081`).
   - Point `matter_ws_url` to your Matter Server (default `ws://core-matter-server:5580/ws`).
   - Optionally point `mqtt_host` to Mosquitto (`core-mosquitto`) for automatic Home Assistant MQTT Discovery.
3. Restart the add-on and click **Open Web UI** (or enable **Show in sidebar**).

## Documentation

- Upstream source & screenshots: https://github.com/ravindrajob/thread2mqtt
- Technical guide: https://blog.ravindra-job.fr/iot/thread2mqtt-rust-equivalent-zigbee2mqtt-thread-matter-home-assistant/
