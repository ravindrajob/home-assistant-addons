#!/bin/sh
set -eu

OPTIONS="/data/options.json"
get_opt() {
  jq -r ".$1 // empty" "$OPTIONS" 2>/dev/null || true
}

DEMO_MODE="$(get_opt demo_mode)"
POLL_SECS="$(get_opt poll_secs)"
READ_ONLY="$(get_opt read_only_mode)"
ALLOW_COMM="$(get_opt allow_commissioning)"
OTBR_URL="$(get_opt otbr_rest_url)"
MATTER_URL="$(get_opt matter_ws_url)"
MQTT_HOST="$(get_opt mqtt_host)"
MQTT_PORT="$(get_opt mqtt_port)"
MQTT_TOPIC="$(get_opt mqtt_base_topic)"
HA_PREFIX="$(get_opt ha_discovery_prefix)"

export THREAD2MQTT_BIND="0.0.0.0:8099"
export THREAD2MQTT_DATA_DIR="/data"
export THREAD2MQTT_POLL_SECS="${POLL_SECS:-15}"
export THREAD2MQTT_READ_ONLY="${READ_ONLY:-true}"
export THREAD2MQTT_ALLOW_COMMISSIONING="${ALLOW_COMM:-false}"
[ -n "$OTBR_URL" ] && export OTBR_REST_URL="$OTBR_URL"
[ -n "$MATTER_URL" ] && export MATTER_WS_URL="$MATTER_URL"
[ -n "$MQTT_HOST" ] && export MQTT_HOST="$MQTT_HOST"
[ -n "$MQTT_PORT" ] && export MQTT_PORT="$MQTT_PORT"
[ -n "$MQTT_TOPIC" ] && export MQTT_BASE_TOPIC="$MQTT_TOPIC"
[ -n "$HA_PREFIX" ] && export HA_DISCOVERY_PREFIX="$HA_PREFIX"

mkdir -p /data
chown -R 1000:1000 /data

if [ "$DEMO_MODE" = "true" ]; then
  export THREAD2MQTT_DEMO=1
  exec su-exec 1000:1000 /usr/local/bin/thread2mqtt --demo --bind 0.0.0.0:8099
else
  export THREAD2MQTT_DEMO=0
  exec su-exec 1000:1000 /usr/local/bin/thread2mqtt --bind 0.0.0.0:8099
fi
