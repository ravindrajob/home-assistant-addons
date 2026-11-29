# Security Policy

## Scope & Defaults

- Every add-on in this repository pulls multi-arch images built from source on GitHub Container Registry (`ghcr.io/ravindrajob/*`).
- All add-ons ship **fail-closed / read-only or demo mode by default**: destructive actions (`allow_commissioning`, `auto_heal`, mower live commands) require explicit user opt-in.
- No secrets are stored in YAML configuration files; Home Assistant Supervisor injects `SUPERVISOR_TOKEN` automatically at runtime when `homeassistant_api: true` is declared.
- `matter_echo_delta_exporter` requests `NET_RAW` only for live BPF capture and drops `CapEff` to `0` right after `SO_ATTACH_FILTER`.

## Reporting a Vulnerability

Please report security issues privately via GitHub Security Advisories on `https://github.com/ravindrajob/home-assistant-addons/security/advisories/new`.
