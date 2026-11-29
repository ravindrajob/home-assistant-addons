# Home Assistant Add-ons by Ravindra JOB

[![License: MIT](https://img.shields.io/badge/License-MIT-0f9d88.svg)](LICENSE)
[![Home Assistant OS](https://img.shields.io/badge/Home%20Assistant-Add--on%20Repository-41BDF5.svg)](https://www.home-assistant.io/addons/)
[![Architectures](https://img.shields.io/badge/Arch-amd64%20%7C%20aarch64-15803d.svg)](repository.yaml)

One-click **Home Assistant OS / Supervised** add-on repository packaging all 4 local-first smart-home apps from [`github.com/ravindrajob`](https://github.com/ravindrajob) with native **Ingress** sidebar UI and automatic `SUPERVISOR_TOKEN` authentication.

- **Technical write-ups:** [blog.ravindra-job.fr](https://blog.ravindra-job.fr/iot/) · **Security:** [`SECURITY.md`](SECURITY.md) · **Changelog:** [`CHANGELOG.md`](CHANGELOG.md)

![Home Assistant Add-ons Repository Architecture](assets/architecture.svg)

## Installation (1-Click)

Click the button below to add this repository directly in Home Assistant OS (**Settings -> Add-ons -> Add-on Store**):

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fravindrajob%2Fhome-assistant-addons)

Or add manually via **Add-on Store -> three dots (top-right) -> Repositories**:

```text
https://github.com/ravindrajob/home-assistant-addons
```

Then reload the Add-on Store, pick any add-on below, click **Install**, adjust options in the **Configuration** tab, and click **Start**.

## Included Add-ons

| Add-on | Upstream Repo | Ingress UI | Purpose |
| :--- | :--- | :---: | :--- |
| [**Thread2MQTT**](thread2mqtt/DOCS.md) | [`ravindrajob/thread2mqtt`](https://github.com/ravindrajob/thread2mqtt) | Yes (`:8099`) | Rust Thread & Matter debugger, live mesh map, 2.4 GHz RF spectrum & MQTT Discovery (`< 1 MB` RSS). |
| [**Dreame A2 3D Cockpit**](dreame_a2/DOCS.md) | [`ravindrajob/dreameA2`](https://github.com/ravindrajob/dreameA2) | Yes (`:8000`) | Offline Three.js `.pcd` 3D LiDAR viewer & live telemetry bridge (`SUPERVISOR_TOKEN` auto-auth). |
| [**HA Drift Sentinel**](ha_drift_sentinel/DOCS.md) | [`ravindrajob/ha-drift-sentinel`](https://github.com/ravindrajob/ha-drift-sentinel) | Metrics (`:9418`) | Golden State anti-drift engine for HA, Zigbee2MQTT & Matter with Prometheus `/metrics`. |
| [**Matter Echo Delta Exporter**](matter_echo_delta_exporter/DOCS.md) | [`ravindrajob/matter-echo-delta-exporter`](https://github.com/ravindrajob/matter-echo-delta-exporter) | Yes (`:9124`) | Passive kernel BPF exporter monitoring encrypted Matter `UDP/5540` ACK deltas (`0` decryption). |

## Local Validation & Tests

```bash
python3 -m pytest -v tests/
```

## Troubleshooting

- **Repository does not refresh:** open **Settings -> Add-ons -> Add-on Store**, click the top-right menu, and click **Check for updates**.
- **Demo mode first:** every add-on defaults to safe read-only / demo mode until you configure your local URLs or turn `demo_mode: false`.
- **Logs:** open the add-on's **Log** tab in Home Assistant to inspect startup configuration.

## Support & License

- Open an issue on [GitHub Issues](https://github.com/ravindrajob/home-assistant-addons/issues) or on the relevant upstream repository.
- Licensed under [MIT](LICENSE) - **Ravindra JOB**.
