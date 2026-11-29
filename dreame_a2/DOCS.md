# Dreame A2 3D LiDAR Cockpit Add-on

Interactive offline Three.js `.pcd` LiDAR point-cloud viewer and telemetry cockpit for the **Dreame Roboticmower A2**.

## Quick Setup

1. Install and start the add-on: Home Assistant Supervisor automatically provides `SUPERVISOR_TOKEN` (`HA_URL=http://supervisor/core`), no manual Long-Lived Access Token required.
2. Open the **Configuration** tab and set `mower_entity_id` to your Dreame mower entity (e.g. `lawn_mower.a2`).
3. Leave `api_auth_token` empty for strictly read-only telemetry, or set a strong token to enable Start / Pause / Dock controls.
4. Click **Open Web UI** (or enable **Show in sidebar**).

## Documentation

- Upstream source & screenshots: https://github.com/ravindrajob/dreameA2
- Technical write-up: https://blog.ravindra-job.fr/iot/dreame-a2-lidar-3d-pcd-passerelle-zero-trust-meteo-pluie/
