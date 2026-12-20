# Phase 2 checklist

Last updated: 2026-12-09

Phase 2 adds functionality on top of the working phase 1 server. Phase 3 (`docs/phase_3/phase-3-checklist.md`) comes after. Do not start it until the checks in `docs/phase_1/server-day-checklist.md` pass. Work top to bottom, change one thing at a time, and take a Proxmox snapshot before risky changes.

## Jellyfin

- [ ] Create the `jellyfin` container or VM and give it a fixed address
- [ ] Create a music folder on the data SSD, follow the layout in `docs/phase_2/media-library.md`, and copy a small batch first
- [ ] Pass the Intel integrated graphics through to Jellyfin if you need hardware transcoding (it is free)
- [ ] Keep Jellyfin's automatic port mapping (UPnP) off
- [ ] Add the libraries and test direct play from the Samsung TV
- [ ] Install the Jellyfin app on the TV (store first, sideload if the TV is too old)
- [ ] Include the Jellyfin VM in the Proxmox backups, and copy the music folder to the external drive

## Offline library (Kiwix)

- [ ] Create the `kiwix` container and give it a fixed address
- [ ] Create `offline/wikipedia` and `offline/maps` folders on the data SSD
- [ ] Copy the ZIM and map files in, and check them against the checksum manifest
- [ ] Test reading Wikipedia from a phone and a PC on the home network
- [ ] Copy the folders to the cold hard drive and store it safely
- [ ] Commit the checksum manifest to git

## Water leak sensors (Govee)

See `docs/phase_2/water-sensors.md`.

- [ ] Write down the model numbers and decide the Home Assistant route
- [ ] Reserve an address for the Govee gateway
- [ ] Place the sensors and test each with a wet finger
- [ ] Add the leak automation and a local audible alarm
- [ ] Add the sensors to the inventory and naming scheme

## Displays

- [ ] Buy the control tablet and the information display last, after Home Assistant is running
- [ ] Build the dashboards and test them

## Smart mirror

Only after the core system runs. See `docs/phase_2/smart-mirror.md`.

- [ ] Create the `magicmirror` container with a fixed address
- [ ] Add the calendar link, weather and news feeds, with secrets kept out of git
- [ ] Open the page from a PC on the home network to check it
- [ ] Set up the Pi kiosk browser pointed at the page, and the nightly screen schedule
- [ ] Test the server-off and internet-down cases

## Extra services

See `docs/phase_2/extra-services.md`. One at a time, and check Proxmox's memory after each.

- [ ] Paperless-ngx document archive
- [ ] Energy monitoring (an electrician installs the panel monitor)
- [ ] Home safety alerts (freeze, open doors, reporting alarms)
- [ ] Local HTTPS names with a reverse proxy
- [ ] Audiobooks, ebooks and podcasts
- [ ] Household apps (recipes, shopping list, inventory)
- [ ] Household wiki
- [ ] Private calendar and contacts (after remote access)

## Network performance

See `docs/phase_2/network-performance.md`.

- [ ] Tune placement, backhaul, cabling and channels after the baseline
- [ ] Set up the `iperf3` container, and optionally Speedtest Tracker
- [ ] Re-test every quarter and after any change

## Sensors

- [ ] Fill in the per-room worksheet in `docs/common/sensor-plan.md`, then buy and place the sensors

## Remote access (optional)

Only after the system has run at home for a few weeks. The preference is Tailscale. Follow Tailscale's current documentation for the exact steps.

- [ ] Decide what you want to reach while away (Home Assistant, photos, music)
- [ ] Create a Tailscale account, and turn on two-factor authentication for the sign-in you use
- [ ] Install Tailscale on the server side, and on each phone or laptop that needs access
- [ ] Keep every router port closed. Tailscale needs no port forwarding
- [ ] Update the security checklist and `docs/common/architecture.md` (D8) to match
- [ ] Test Immich uploads and music playback from away

## Spare network gear (optional)

- [ ] Identify the access point model and the PoE injector voltage
- [ ] Decide whether to use the EdgeRouter X (see `docs/phase_1/network-plan.md`)
