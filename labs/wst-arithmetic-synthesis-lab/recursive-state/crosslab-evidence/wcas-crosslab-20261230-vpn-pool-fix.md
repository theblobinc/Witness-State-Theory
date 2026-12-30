# VPN pool fix — Dec 30, 2026 (Hugh go-ahead 10:33 AM)

Scope: VPNGate OpenVPN slot pool + loopback CONNECT broker under
/var/www/xavi/search-elastic/xavi-vpn/ on prod3 and vm1. Fixes for the two
defects diagnosed in the Dec 30 inventory/revival run. xavi-search service
config untouched; cron-body VPN fallback wiring NOT done (separate step).

## Defect 1 — manager health publication flicker (FIXED)

`bin/vpngate-proxy-pool-manager.sh`: `_update_health_file` rebuilt
healthy-slots.txt every pass from parallel probes with --connect-timeout 1 /
--max-time 2.5 (fallback 3 s). Live-but-slow tunnels (6.5–11 s come-up)
flickered out, collapsing qualified capacity between passes.

Fix (script-level defaults, env-overridable; the Dec 30 tuning drop-ins for
START_ATTEMPTS/REPAIR_TRIES are unchanged and still in force):
- PROBE_CONNECT_TIMEOUT=${XAVI_FREE_VPN_PROBE_CONNECT_TIMEOUT:-3}
- PROBE_MAX_TIME=${XAVI_FREE_VPN_PROBE_MAX_TIME:-12} — both probe endpoints
  (api.ipify.org, icanhazip.com) now use these.
- Hysteresis in _update_health_file: a genuine probe success clears
  slot-N.probe_fails and stamps slot-N.healthy_at. A failed probe increments
  probe_fails; a slot that was published last pass stays published with its
  last-known IP while fails < HEALTH_FAIL_THRESHOLD (default 3) AND its last
  genuine success is younger than HEALTH_GRACE_AGE (default 900 s).
  healthy_at is only stamped on genuine success, so grace cannot extend
  itself.

## Defect 2 — broker qualification by file mtime only (FIXED)

`search-broker-v1.py`: snapshot() qualified slots purely on healthy-slots.txt
and slot-N.ip mtimes (<=180 s), so a slot with no running container was
listed healthy (observed: vm1 slot 2, port refusing).

Fix: snapshot() additionally requires slot_live(slot) — a real TCP connect to
127.0.0.1:BASE_PORT+slot (the slot's published gluetun proxy port),
timeout 0.6 s, result cached 10 s per slot. A slot with nothing listening
never qualifies. Ports, token scheme, allowlist (incl. the Dec 30 GitHub +
arXiv admission), and health-endpoint shape are unchanged.

## Files changed (sha256 prefixes, before -> after)

- prod3 manager vpngate-proxy-pool-manager.sh: e7dbe3f57015297b -> efbcf82ce2f35e1f
- vm1 manager vpngate-proxy-pool-manager.sh: 83d003f219e378cd -> 5f6583be2b9da5ee
  (the two nodes carry different manager versions; the same patch applied to both)
- prod3 broker /mnt/mc/xavi/xavi-vpn/search-broker-v1.py: f4e23eb8041d52d7 -> 4bcf3eb06fff789c
- vm1 broker /var/www/xavi/search-elastic/xavi-vpn/search-broker-v1.py: f4e23eb8041d52d7 -> 4bcf3eb06fff789c
- Backups: *.bak-vpnfix-20261230T174729Z (prod3), *.bak-vpnfix-20261230T174734Z (vm1),
  sha-verified copies of the pre-fix files.
- bash -n OK on both managers; py_compile OK on both brokers.
- xavi-search-vpn-broker.service restarted on both nodes (active);
  xavi-search-vpngate-maintain.service restarted on both nodes.

## Timer persistence (verified)

- prod3: xavi-search-vpngate-maintain.timer is-enabled = enabled;
  unit has Persistent=true, OnBootSec=45s, OnUnitInactiveSec=1min,
  WantedBy=timers.target. The Dec 28 anchor loss does not recur: the timer
  is enabled and was active throughout.
- vm1: maintain.timer is-enabled = enabled (same unit pattern);
  broker service enabled on both nodes.

## Verification receipts

- Broker live-check proven by effect (vm1): after a completed pass published
  slot 3 (222.117.162.45) while no vpngate container was running and ports
  20001–20004 all refused connections, the patched broker reported
  qualified_slots 0 / capacity_available false — the dead published slot no
  longer qualifies. Under the old code it would have qualified on mtimes.
- Hysteresis machinery proven in production: slot-N.probe_fails sidecars are
  written by the new code on both nodes (prod3 all slots at 9 consecutive
  failed update cycles at last sample; vm1 at 7, with slots 1/2 carrying
  healthy_at from a genuine success and fails=4 — past the threshold of 3,
  so correctly no longer grace-kept).
- Health endpoints answer on both nodes (127.0.0.1:8529/__xavi/health,
  ok=true) after restart.

## NOT holding — sustained capacity (evidence, not papered over)

Sustained qualified capacity was NOT achieved in the ~40 min post-fix
observation window, and end-to-end CONNECT from prod4 therefore could not
complete on either tunnel (both returned 503 no_qualified_exit — the
correct response with zero qualified slots; no false qualification).

Pass-by-pass healthy-slot counts: prod3 — 0 at every sampled pass across the
window (probe_fails reached 9 on all slots). vm1 — transient {1,2} then {3}
around the fix landing, then 0 with fails accumulating (7 at last sample).

Root cause is upstream of both defects: candidate liveness. gluetun logs
show OpenVPN stuck at "Attempting to establish TCP connection" to VPNGate
servers (e.g. 39.110.50.237:1811, 121.109.224.163:1361); slot proxy ports
accept TCP but CONNECT through the tunnel aborts/times out — the tunnels
never carry traffic in this window, so the (now honest) probes qualify
nothing. This matches the revival run's finding (~140 consecutive scout
probe failures against the unproven reserve). The publication and
qualification defects are fixed; when candidates with live servers rotate
in, publication will now hold them across passes (12 s probes + hysteresis)
and the broker will only qualify slots that actually accept connections.
