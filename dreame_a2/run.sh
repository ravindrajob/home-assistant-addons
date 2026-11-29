#!/bin/sh
set -eu

eval "$(python3 - <<'PY'
import json, os, shlex
from pathlib import Path

opts = {}
p = Path("/data/options.json")
if p.is_file():
    opts = json.loads(p.read_text(encoding="utf-8"))

env = {
    "HOST": "0.0.0.0",
    "PORT": "8000",
    "HA_URL": "http://supervisor/core",
    "HA_TOKEN": os.getenv("SUPERVISOR_TOKEN", ""),
    "MOWER_ENTITY_ID": str(opts.get("mower_entity_id") or "lawn_mower.a2"),
    "RAIN_SENSOR_ENTITY_ID": str(opts.get("rain_sensor_entity_id") or ""),
    "API_AUTH_TOKEN": str(opts.get("api_auth_token") or ""),
}
for k, v in env.items():
    print(f"export {k}={shlex.quote(v)}")
PY
)"

exec python3 /app/backend/main.py
