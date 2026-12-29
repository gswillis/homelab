# Phase 4 checklist

Last updated: 2026-12-24

Do not start phase 4 until phases 1–3 are stable and you hit a real limit (storage, downtime, or network isolation) documented in `docs/phase_4/phase-4-roadmap.md`.

## Storage (Option B NAS)

- [ ] Confirm the trigger (data SSD >75% full, large video library, or desire for mirrored storage)
- [ ] Choose a multi-bay NAS and drives, and verify UPS runtime covers both server and NAS
- [ ] Migrate photos, music, and Paperless-ngx archives with verified checksums
- [ ] Keep external offline and cloud backups active for Tier 1 data

## Redundancy (Proxmox cluster & PBS)

- [ ] Add a second node (plus a third or QDevice for quorum)
- [ ] Consider network/PoE Zigbee and Z-Wave coordinators so Home Assistant can fail over
- [ ] Deploy Proxmox Backup Server (PBS) and verify a test restore

## Network segmentation (VLANs)

- [ ] Replace the router or switch eero to bridge/AP mode
- [ ] Configure `Trusted`, `IoT`, `Cameras`, and `Guest` VLANs with firewall rules
- [ ] Confirm Pi-hole shows per-device stats across allowed VLANs
- [ ] Re-test TV streaming apps, Jellyfin local discovery, and Home Assistant reachability

## Unparked projects

- [ ] Frigate NVR on a dedicated drive/VM and isolated `Cameras` VLAN
- [ ] Local voice satellites / Assist pipeline
- [ ] Optional local LLM node for offline alert summaries

## Upgrades and polish

- [ ] Replace PIR with mmWave sensors in rooms where stationary detection matters
- [ ] Set up InfluxDB + Grafana for multi-year energy and server telemetry
- [ ] Consolidate gear into a 10-inch mini rack with labeled cabling and updated diagrams

## After each change

- [ ] Update `docs/common/architecture.md`, `docs/common/devices.md`, and `docs/phase_1/network-plan.md`
- [ ] Update `docs/common/household-guide.md` if anything visible to the household changed
