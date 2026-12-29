# Docs

The docs are split by phase.

- **common:** applies to every phase. The architecture, the diagrams, the device inventory, naming, accounts and tools, the plan, the household guide, the issues list and the moving plan.
- **phase_1:** implementing basic server functionality: the network, the server, Pi-hole, Home Assistant, Immich, Forgejo, backups and power.
- **phase_2:** adding functionality: Jellyfin, the offline library, the smart mirror, water leak sensors, displays, remote access and spare gear.
- **phase_3:** seasonal and fun automation: the Christmas tree and exterior lights, a live info dashboard, soil and garden sensors, and extra automations.
- **phase_4:** future prosumer roadmap: dedicated NAS, Proxmox cluster/PBS, VLANs, Frigate, local voice/AI, mmWave presence, telemetry, and rack cleanup.

Phase 2 starts only after the phase 1 checks pass. Phase 3 builds on a working phase 1.

## common

| File | What it is |
|---|---|
| `common/architecture.md` | Design options, decisions D1 to D39, failure walkthrough, runbooks, drills, open decisions |
| `common/flow-diagrams.md` | Today's flow and the full plan as diagrams, with phase 2 items marked |
| `common/devices.md` | Inventory of sensors and other devices |
| `common/naming-scheme.md` | How to name rooms, devices, containers and VMs |
| `common/password-manager.md` | Password manager options and what to store |
| `common/ssh-setup.md` | SSH key setup on Windows |
| `common/plan.md` | The plan for beginners |
| `common/household-guide.md` | A plain-language guide for the rest of the household |
| `common/github-issues.md` | Labels and issues, by phase |
| `common/moving-plan.md` | What to do now and later, around the move |
| `common/ideas.md` | Ten more ideas each for phase 1 and phase 2, waiting for your decision |
| `common/sensor-plan.md` | How many sensors and plugs per room, with a worksheet |

## phase_1

| File | What it is |
|---|---|
| `phase_1/network-plan.md` | Router facts, eero notes, address plan, DNS design, rules |
| `phase_1/server-day-checklist.md` | Step-by-step checklist for the core server |
| `phase_1/marketplace-shopping.md` | What to buy used, what to check, how to set alerts |
| `phase_1/home-assistant-study-guide.md` | Concepts, examples and a quiz |
| `phase_1/operations.md` | Monitoring, alerts, hardening, backups, config export, file share, start page |

## phase_2

| File | What it is |
|---|---|
| `phase_2/phase-2-checklist.md` | Checklist for everything in phase 2 |
| `phase_2/media-library.md` | Jellyfin: music first, folders, backup tiers, the Samsung TV |
| `phase_2/offline-library.md` | Wikipedia and maps, drive plan, cold storage, checksums |
| `phase_2/smart-mirror.md` | Smart mirror design, parts, build and failure modes |
| `phase_2/smart-mirror-shopping-list.md` | Everything to buy for the mirror |
| `phase_2/water-sensors.md` | Govee water leak sensors: routes, rules, checklist |
| `phase_2/extra-services.md` | Paperless, energy, safety alerts, HTTPS, books, household apps, wiki, calendar |
| `phase_2/network-performance.md` | Speed baseline, tuning, Zigbee and Wi-Fi channels |

## phase_3

| File | What it is |
|---|---|
| `phase_3/christmas-tree.md` | Automating a dumb Christmas tree: options, parts, safety, automations, checklist |
| `phase_3/phase-3-checklist.md` | Checklist for everything in phase 3 |
| `phase_3/info-dashboard.md` | Live sports, news and interests, driven by a parameters file |
| `phase_3/garden-sensors.md` | Soil moisture and garden sensors for indoor and outdoor plants |
| `phase_3/exterior-lights.md` | Strings of exterior lights: outdoor plugs, cold ratings, load, GFCI, zones, automations |
| `phase_3/extra-automations.md` | Ten additional seasonal, ambient, and quality-of-life automations |

## phase_4

| File | What it is |
|---|---|
| `phase_4/phase-4-roadmap.md` | Future prosumer infrastructure and resilience roadmap |
| `phase_4/phase-4-checklist.md` | Checklist for phase 4 upgrades |

## Rules for new docs

- Put a new doc in the phase it belongs to. Put cross-cutting docs in `common`.
- Refer to other docs by their full path, for example `docs/phase_2/water-sensors.md`.
- Never commit secrets, PINs, QR codes or API keys.
