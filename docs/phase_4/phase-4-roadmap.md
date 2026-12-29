# Phase 4: prosumer infrastructure and resilience

Last updated: 2026-12-24

Phase 4 is a future roadmap—not part of the initial $1,200 budget or the first post-move build. Do not start any item here until phases 1 through 3 are stable and you actually hit a limit of the single-box setup (Option A in `docs/common/architecture.md`).

## Goals

- Eliminate the single-box point of failure for DNS, Home Assistant, and storage.
- Separate trusted devices, smart-home/IoT gear, and cameras onto isolated networks.
- Revisit parked ideas (local cameras and local voice) once hardware headroom and network separation exist.

## 1. Dedicated NAS (moving to Option B)

- **Trigger:** the 4 TB data SSD exceeds ~75% capacity, a large video library appears, or you want mirrored storage separate from Proxmox experiments.
- **What changes:** photos, music, Paperless-ngx archives, and large media move to a multi-bay NAS with mirrored drives (RAID/ZFS). Immich and Jellyfin either run on the NAS or mount shares over Ethernet.
- **Rule:** a mirror protects uptime, not data. Keep external offline backups and the encrypted cloud copy for Tier 1 data.

## 2. Proxmox cluster and Proxmox Backup Server (PBS)

- **Trigger:** rebooting `pve01` for maintenance annoys the household because Pi-hole and Home Assistant drop out.
- **What changes:** add a second (and ideally third for quorum, or a lightweight QDevice) mini PC running Proxmox VE to enable live migration and high availability. Add a dedicated **Proxmox Backup Server** (PBS) for deduplicated, verified VM and container backups.
- **Note:** keep USB Zigbee/Z-Wave sticks plugged into one known host (or move to PoE/network coordinators) if you want Home Assistant to fail over cleanly between nodes.

## 3. Network segmentation (VLANs) and dedicated firewall

- **Trigger:** you retire the rented eero (or put it in bridge/AP mode) and want true isolation for IoT devices, cameras, and guest traffic—plus per-device stats in Pi-hole.
- **Hardware:** OPNsense, UniFi, or the spare Ubiquiti gear noted in `docs/phase_1/network-plan.md` paired with a managed switch.
- **Suggested VLANs:**
  - `Trusted` — PCs, phones, NAS, and Proxmox management
  - `IoT` — smart plugs, Govee gateway, smart TVs (restricted outbound/lateral access)
  - `Cameras` — no internet access at all
  - `Guest` — internet only

## 4. Local security cameras (unparking Frigate)

- **Trigger:** network segmentation (`Cameras` VLAN) and dedicated storage are in place.
- **What:** wired PoE IP cameras recording locally to **Frigate** using Intel OpenVINO hardware acceleration for person, vehicle, and package detection—no cloud subscriptions.
- **Safety and privacy:** keep camera footage on its own drive (never the photo SSD), run Frigate in its own VM so heavy load cannot disrupt Zigbee/Z-Wave, and check local privacy rules around camera angles.

## 5. True local AI and voice control

- **Trigger:** spare CPU/RAM or a dedicated small GPU node is available.
- **What:** unpark Home Assistant's local Assist voice pipeline with privacy-first room satellites, and optionally a small local LLM server to summarize alerts or run offline yes/no checks on sensor states.

## 6. mmWave room presence and Bayesian occupancy

- **Trigger:** basic PIR motion sensors annoy you by turning off lights while you sit still reading or working.
- **What:** upgrade key rooms (office, living room, bedrooms) to 24 GHz/60 GHz mmWave radar sensors that detect stationary presence, combined with Home Assistant Bayesian sensors for accurate home/room state.

## 7. Long-term telemetry (InfluxDB + Grafana) and rack cleanup

- **What:** export energy, temperature, UPS, and server metrics from Home Assistant and Proxmox into InfluxDB and visualize multi-year trends in Grafana.
- **Physical cleanup:** consolidate the mini PC(s), managed switch, patch panel, PoE injector, and UPS into a compact **10-inch mini rack** with labeled Ethernet cables and proper airflow.

## Budget note

Phase 4 has no fixed budget ceiling. Price each upgrade individually when you hit its trigger, and keep the phase 1 rules intact (no unnecessary port forwarding, unique passwords, verified backups before migrations).
