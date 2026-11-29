#!/bin/sh
set -eu

OPTIONS="/data/options.json"
get_opt() {
  jq -r ".$1 // empty" "$OPTIONS" 2>/dev/null || true
}

DEMO_MODE="$(get_opt demo_mode)"
IFACE="$(get_opt interface)"
BRIDGE_IP="$(get_opt bridge_ip)"
HEALTH_URL="$(get_opt bridge_health_url)"
ACK_MS="$(get_opt ack_timeout_ms)"
AUTO_PREFIX="$(get_opt auto_discover_prefix)"

if [ "$DEMO_MODE" = "true" ]; then
  exec su-exec 1000:1000 /usr/local/bin/matter-echo-delta-exporter --demo --bind 0.0.0.0:9124
fi

cat > /data/config.yaml <<EOF
capture:
  interface: "${IFACE:-eth0}"
  matter_port: 5540
  mdns_port: 5353
  drop_privileges_after_bpf: true
bridge:
  ip: "${BRIDGE_IP:-198.51.100.20}"
  health_url: "${HEALTH_URL:-http://127.0.0.1:8482/}"
  ack_timeout_ms: ${ACK_MS:-1800}
  standalone_ack_filter: true
server:
  bind: "0.0.0.0:9124"
  enable_ui: true
auto_discover_prefix: "${AUTO_PREFIX}"
controllers: {}
EOF

exec /usr/local/bin/matter-echo-delta-exporter --config /data/config.yaml
