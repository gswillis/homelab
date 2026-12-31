# Homelab

Plans, configs and notes for my home server. No outside access, local first.

- **Phase 1:** basic server functionality (Proxmox, Pi-hole, Home Assistant, Immich, Forgejo, backups and power).
- **Phase 2:** adding functionality (Jellyfin, offline library, smart mirror, water leak sensors, displays, remote access).
- **Phase 3:** fun, medium goals and quality-of-life projects (the Christmas tree, exterior lights, a live info dashboard and garden sensors).
- **Phase 4:** big lifts and long-term goals (candidates include offsite backup, cameras, EV charging and a network rebuild).

Last updated: 2026-12-09

## Folder map

```text
homelab/
  README.md                          this file and the tracker
  .gitignore                         keeps secrets and big files out
  docs/
    README.md                        index of the docs by phase
    common/                          applies to every phase
      architecture.md                design options, decisions D1 to D39, failure walkthrough, drills
      flow-diagrams.md               diagrams, with phase 2 items marked
      devices.md                     inventory of sensors and other devices
      naming-scheme.md               how to name rooms, devices, containers and VMs
      password-manager.md            options and what to store
      ssh-setup.md                   SSH key setup on Windows
      plan.md                        the plan for beginners
      household-guide.md             plain-language guide for the household
      github-issues.md               labels and issues, by phase
      moving-plan.md                 what to do now and later, around the move
      sensor-plan.md                 how many sensors and plugs per room
      ideas.md                       ten more ideas each for phase 1 and phase 2, to decide
      ideas-phase-3-4.md             ten ranked ideas each for phase 3 and phase 4, to decide
    phase_1/                         basic server functionality
      network-plan.md                router facts, eero notes, address plan, DNS
      server-day-checklist.md        step-by-step checklist for the core server
      marketplace-shopping.md        what to buy used, and how to set alerts
      home-assistant-study-guide.md  concepts, examples and a quiz
      operations.md                  monitoring, alerts, hardening, backups, start page
    phase_2/                         adding functionality
      phase-2-checklist.md           checklist for everything in phase 2
      media-library.md               Jellyfin: music first, folders, backup tiers
      offline-library.md             Wikipedia and maps, drive plan, cold storage
      smart-mirror.md                smart mirror design, parts, build
      smart-mirror-shopping-list.md  everything to buy for the mirror
      water-sensors.md               Govee water leak sensors
      extra-services.md              Paperless, energy, safety alerts, HTTPS, books, apps, wiki, calendar
      network-performance.md         speed baseline, tuning, Zigbee and Wi-Fi channels
    phase_3/                         fun, medium goals and quality-of-life projects
      christmas-tree.md              automating a dumb Christmas tree
      exterior-lights.md             strings of exterior lights
      info-dashboard.md              live sports, news and interests dashboard
      phase-3-checklist.md           checklist for everything in phase 3
    phase_4/                         big lifts, subdivided and prioritized later
      phase-4-overview.md            candidates, dependencies, how to subdivide
      big-lifts.md                   staged checklists for all ten big lifts
      phase-4-checklist.md           summary checklist for phase 4
      garden-sensors.md              soil moisture and garden sensors
      fun-projects.md                ten fun projects (lighting, music, photo frame and more)
      now-playing-display.md         what you are listening to, last ten songs, today's vibe
      vinyl-recognition.md           recognizing records on a dumb record player
  scripts/
    create-issues.ps1                creates the GitHub labels and issues (run once)
  homeassistant/
    secrets.example.yaml             placeholders only, never real values
  esphome/                           ESPHome device files, later
  docker/                            compose files (Immich and others), later
```

## Rules

- Never commit `secrets.yaml`, passwords, API keys, Wi-Fi passwords, calendar links, or Z-Wave PINs, QR codes and DSKs. Those go in the password manager.
- Commit small and often. One change, one commit, with a message that says what changed.
- Barcodes (EAN numbers), FCC IDs and model names are fine to commit. They are public product IDs.
- **Never use the Z-Wave smart plug with an EV charger.** GM says not to use wall adapters or extension cords of any kind with its charge cord, and the plug's documented load types do not include EV charging. See `docs/common/devices.md`.
- Remote access: none for now. If added later, use Tailscale (no port forwarding).
- Put new docs in the phase they belong to. Put cross-cutting docs in `common`.

## Tracker

The open items are also written up as GitHub issues in `docs/common/github-issues.md`, with a script to create them (`scripts/create-issues.ps1`). No issues have been created yet. Once they exist on GitHub, track progress there.

Status key: `[x]` done, `[ ]` to do, `[-]` skipped on purpose.

### Common

- [x] Local repo and private GitHub repo set up, docs committed
- [x] Option A (one box) chosen over a NAS, 2026-11-25
- [x] Mini PC with SSDs, one 4 TB data SSD plus a hard drive, 2026-12-06
- [ ] Set up a password manager (`docs/common/password-manager.md`)
- [ ] Secure the GitHub account with two-factor
- [ ] Generate an SSH key and add it to GitHub (`docs/common/ssh-setup.md`)
- [ ] Review the open decisions in `docs/common/architecture.md`
- [ ] Moving soon, new place unknown: do the location-free tasks now and hold the rest (`docs/common/moving-plan.md`)
- [ ] Sensor plan: fill in the per-room worksheet from the new floor plan (`docs/common/sensor-plan.md`)
- [ ] Capacity: aim for 32 GB of RAM or an upgradable mini PC, for the added services

### Phase 1: basic server functionality

Sensors
- [x] Sensor 1 identified: Shelly BLU H&T ZB (Zigbee and Bluetooth temperature and humidity sensor)
- [x] Sensor 2 identified: Shelly Wave Plug US (Z-Wave smart plug with power metering), FCC ID 28DC6-WAVEPLUGUS
- [x] Z-Wave region confirmed: US version at 908.4 MHz, so buy a US Z-Wave stick
- [ ] Photograph each box and label, including the Wave Plug's DSK label with the 5-digit PIN, into the password manager
- [ ] Do not pair either device to anything else yet

Network (redo at the new place)
- [x] Router is an eero (rented), connected to an owned modem
- [x] Router can reserve fixed addresses and set custom DNS (no eero Plus)
- [x] Leave IPv6 off for now
- [ ] Note the eero model, subnet and DHCP range in `docs/phase_1/network-plan.md`
- [ ] Confirm the modem is modem-only
- [ ] Find the monthly eero rental fee, and decide about buying later

Repo and learning
- [ ] Fill in the rooms in `docs/common/devices.md` and agree the names in `docs/common/naming-scheme.md`
- [ ] Read `docs/phase_1/home-assistant-study-guide.md` and take the quiz

Photos
- [ ] Check the library size and clean up. Do not start a full Takeout until the drives exist

Buying (after the move is simpler)
- [ ] Set up Marketplace and eBay alerts (`docs/phase_1/marketplace-shopping.md`)
- [ ] Choose the mini PC, then buy the 4 TB data SSD and the hard drive, a UPS, and the Zigbee and Z-Wave sticks

Build
- [ ] Server day (`docs/phase_1/server-day-checklist.md`)
- [ ] Pair the two Shelly devices
- [ ] Switch the eero DNS to Pi-hole and test the streaming apps
- [ ] Backups and restore drills
- [ ] Move photos from Google Photos to Immich

Operations and monitoring (`docs/phase_1/operations.md`)
- [ ] Uptime monitoring and alert routing
- [ ] Hardening baseline
- [ ] Drive, temperature and UPS health alerts
- [ ] Backup retention, verification, restore test and recovery kit
- [ ] Config export to git
- [ ] File share and PC backup
- [ ] Local DNS names and the household start page
- [ ] Home Assistant basics pack, with the Zigbee channel chosen before pairing
- [ ] Immich family setup
- [ ] Baseline network test (`docs/phase_2/network-performance.md`)

### Phase 2: adding functionality

Start only after the phase 1 checks pass. See `docs/phase_2/phase-2-checklist.md`.

- [ ] Music: check size, tags and folders, then set up Jellyfin (`docs/phase_2/media-library.md`)
- [ ] Find the Samsung TV model year and check for the Jellyfin app
- [ ] Offline library: check data caps, download Wikipedia and maps, record checksums (`docs/phase_2/offline-library.md`)
- [ ] Govee water sensors: identify models, choose the Home Assistant route, place and test (`docs/phase_2/water-sensors.md`)
- [ ] Displays: control tablet and information display, bought last
- [ ] Smart mirror: wall spot, frame, display, Pi, mirror sheet, MagicMirror (`docs/phase_2/smart-mirror.md`)
- [ ] Spare Ubiquiti gear: identify the access point and injector voltage, then decide
- [ ] Remote access with Tailscale, optional
- [ ] Extra services (`docs/phase_2/extra-services.md`): Paperless-ngx, energy monitoring, home safety alerts, local HTTPS, audiobooks and ebooks, household apps, household wiki, private calendar
- [ ] Network performance: tune placement, backhaul, cabling and channels, then re-test every quarter (`docs/phase_2/network-performance.md`)
- Parked from phase 2, now phase 4 candidates: local cameras (Frigate) and a local voice assistant (`docs/phase_4/phase-4-overview.md`)

### Phase 3: fun, medium goals

Builds on a working phase 1. Checklist: `docs/phase_3/phase-3-checklist.md`.

- [ ] Christmas tree and exterior lights (`docs/phase_3/christmas-tree.md`, `docs/phase_3/exterior-lights.md`)
- [ ] Info dashboard (`docs/phase_3/info-dashboard.md`)
- [ ] Garden sensors (`docs/phase_3/garden-sensors.md`)
- [ ] Ten fun projects (`docs/phase_3/fun-projects.md`): lighting scenes, appliance alerts, movie night, photo frame, multi-room music, climate comfort, air quality, guest mode, window coverings, game server
- [ ] Now playing display (`docs/phase_3/now-playing-display.md`)
- [ ] Record player recognition (`docs/phase_3/vinyl-recognition.md`)

### Phase 4: big lifts

All ten included on 2026-12-26, to be subdivided and prioritized later. Staged checklists are in `docs/phase_4/big-lifts.md`, and the summary is in `docs/phase_4/phase-4-checklist.md`.

- [ ] Offsite backup and redundancy
- [ ] Local camera recording (Frigate)
- [ ] Smart EV charging and energy management
- [ ] Network rebuild
- [ ] Structured wiring
- [ ] Entry and access
- [ ] Local voice assistant
- [ ] Power resilience
- [ ] NAS and storage expansion
- [ ] Local AI services

## Related docs

- The current plan is `docs/common/plan.md`. The old Claude Doc version is out of date and is not used.
- Home system guide for everyone (Claude Doc): https://claude.ai/artifact/EK3qYxEh1GnvbNwvT8KciU
- Password manager guide for the homelab (Claude Doc): https://claude.ai/artifact/JF3u9Fiz3Z7crv5aYFtN6B
