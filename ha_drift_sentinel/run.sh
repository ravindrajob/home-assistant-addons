#!/bin/sh
set -eu

eval "$(python3 - <<'PY'
import json, os, shlex
from pathlib import Path

opts = {}
p = Path("/data/options.json")
if p.is_file():
    opts = json.loads(p.read_text(encoding="utf-8"))

cfg_path = Path(str(opts.get("config_file") or "/config/ha_drift_sentinel.yaml"))
if not cfg_path.is_file():
    cfg_path.parent.mkdir(parents=True, exist_ok=True)
    example = Path("/app/config.yaml.example").read_text(encoding="utf-8")
    # Default to Home Assistant Supervisor core URL inside HA OS
    example = example.replace("http://127.0.0.1:8123", "http://supervisor/core")
    cfg_path.write_text(example, encoding="utf-8")

env = {
    "HA_TOKEN": os.getenv("SUPERVISOR_TOKEN", ""),
    "ALERT_WEBHOOK_URL": str(opts.get("alert_webhook_url") or ""),
    "SENTINEL_DEMO": "1" if opts.get("demo_mode") else "0",
    "SENTINEL_AUTO_HEAL": "1" if opts.get("auto_heal") else "0",
    "SENTINEL_CONFIG": str(cfg_path),
}
for k, v in env.items():
    print(f"export {k}={shlex.quote(v)}")
PY
)"

if [ "$SENTINEL_DEMO" = "1" ]; then
  exec python3 /app/src/ha_drift_sentinel.py --demo
fi

if [ "$SENTINEL_AUTO_HEAL" = "1" ]; then
  exec python3 /app/src/ha_drift_sentinel.py --config "$SENTINEL_CONFIG" --serve --auto-heal
fi

exec python3 /app/src/ha_drift_sentinel.py --config "$SENTINEL_CONFIG" --serve
