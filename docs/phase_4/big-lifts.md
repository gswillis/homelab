# Phase 4 big lifts

Last updated: 2026-12-26

All ten phase 4 ideas were included on 2026-12-26. Each is a big lift to be subdivided and prioritized later. This doc gives each one a staged checklist. The stages are: research, decision, budget, prepare, install, test, document. The ranking and the reasons are in `docs/common/ideas-phase-3-4.md`, and the dependency diagram is in `docs/phase_4/phase-4-overview.md`.

Facts come from December 2026 searches where noted. Prices were not checked, so every budget line is to be filled in at research time.

## Rules for every big lift

- Start nothing until phases 1 and 2 are stable.
- One big lift at a time.
- Take a backup and a snapshot before changing anything.
- Tell the household before any change that can cut the internet or power.

## 1. Offsite backup and redundancy

- **Goal:** protect what cannot be replaced (photos, documents, purchased music) against the loss of the server, the house or the backup drive. Also add a secondary Pi-hole.
- **Notes:** your plan has one data SSD with no mirror. A second machine (Proxmox Backup Server, for example, is usually run on separate hardware) can hold backups, and an encrypted offsite copy goes to the cloud or a trusted person's home.
- [ ] Research: second machine options, cloud storage prices, upload time for the data size
- [ ] Decision: which data goes offsite, and where
- [ ] Budget: hardware, storage and monthly cost
- [ ] Prepare: encryption keys saved in the password manager and on paper
- [ ] Install: the second machine, the secondary Pi-hole and the first offsite copy
- [ ] Test: restore a folder from each copy
- [ ] Document: update the recovery kit and the architecture

## 2. Local camera recording (Frigate)

- **Goal:** record cameras in your house with object detection, working with Home Assistant. This was parked earlier as P2-2.
- **Notes:** Frigate's current advice favors a modern Intel mini PC using OpenVINO, and Coral accelerators are no longer recommended for most new installs. One user got about 30 days of continuous recording for 12 cameras on a purpose-sized drive. Keep video off the photo SSD. One community user reported camera trouble on the same machine making their Zigbee network unreliable, so run it in its own VM.
- [ ] Research: camera models (PoE, wired, local stream), storage per camera
- [ ] Decision: how many cameras and where (privacy for visitors and neighbors)
- [ ] Budget: cameras, PoE switch, a video drive
- [ ] Prepare: wiring (see big lift 5)
- [ ] Install: Frigate in its own VM with hardware decoding
- [ ] Test: detection, recording, and what happens when storage fills
- [ ] Document

## 3. Smart EV charging and energy management

- **Goal:** a Level 2 charger with scheduling, time-of-use awareness and energy reporting in Home Assistant. You own a Chevy Blazer EV.
- **Notes:** a community report says the GM Energy PowerUp 2 is a Delta AC MAX that works fully locally over OCPP, with no GM cloud. OpenEVSE has a built-in local integration. Choose one scheduler (the car, the app, the charger or Home Assistant) and leave the others off, using Home Assistant for alerts and reporting. Do not use a smart plug on an EV charger.
- [ ] Research: chargers, panel capacity, your electricity rates
- [ ] Decision: the charger, and which system schedules charging
- [ ] Budget: charger, electrician, permit
- [ ] Prepare: panel capacity check, and the energy monitor from `docs/phase_2/extra-services.md`
- [ ] Install: by an electrician
- [ ] Test: schedule, a stop, and what happens in an outage
- [ ] Document

## 4. Network rebuild

- **Goal:** your own router and access points (the spare Ubiquiti gear is a start), VLANs that isolate smart devices and guests, wired backhaul and per-device Pi-hole stats.
- **Notes:** a mistake takes the whole house offline. Do it when nobody is online, after the core system is stable and after the move.
- [ ] Research: router and access point options, controller software requirements
- [ ] Decision: the layout and the VLANs
- [ ] Budget
- [ ] Prepare: a written rollback plan, and the eero kept ready
- [ ] Install: one change at a time
- [ ] Test: every device type, the streaming apps and the smart devices
- [ ] Document: update `docs/phase_1/network-plan.md`

## 5. Structured wiring

- **Goal:** Ethernet runs to key rooms, wall jacks, a patch panel, a PoE switch and a small network cabinet. It is the base for cameras and the network rebuild.
- **Notes:** drilling and fire-stopping rules apply. Check permission if you rent. Do it before the walls are finished and the furniture is set.
- [ ] Research: where cables should go, and a low-voltage contractor or doing it yourself
- [ ] Decision: rooms, jacks and the cabinet location
- [ ] Budget: cable, jacks, patch panel, switch
- [ ] Prepare: permission, and a route plan
- [ ] Install, label every cable at both ends
- [ ] Test: each run at its full speed
- [ ] Document the run map

## 6. Entry and access

- **Goal:** a smart lock, a video doorbell and a garage door controller.
- **Notes:** a Z-Wave or Zigbee lock gives local control. Many doorbells depend on a cloud, while PoE doorbells with a local stream work better with Frigate. Keep a physical key and a battery plan. Check your lease or association rules.
- [ ] Research: local-control locks and doorbells
- [ ] Decision
- [ ] Budget
- [ ] Prepare: check door thickness and the lock hardware, and permission
- [ ] Install
- [ ] Test: battery alerts and a power or network outage
- [ ] Document

## 7. Local voice assistant

- **Goal:** talk to your home with Home Assistant's Assist, with speech handled in your house. This was parked earlier as P2-3.
- **Notes:** the Voice Preview Edition speaker is $59 at its recommended price. Fully local speech recognition is recommended on an Intel N100 or better, and a lighter "Focused Local" mode handles limited commands on weaker hardware. It is labelled a preview, and quality depends on hardware and language. It pairs with multi-room music (phase 3).
- [ ] Research: current speaker and server requirements
- [ ] Decision: the rooms, and local or lighter mode
- [ ] Budget
- [ ] Install: the speech services, then one speaker
- [ ] Test: false activations and accuracy
- [ ] Document

## 8. Power resilience

- **Goal:** a larger or online UPS for the network and server, outage notifications, and a plan for a generator or home battery, plus backup power for a sump pump if you have one.
- **Notes:** never connect a generator to the house without a proper transfer switch.
- [ ] Research: runtime for your load, and options
- [ ] Decision
- [ ] Budget
- [ ] Prepare: an electrician for any generator or battery connection
- [ ] Install
- [ ] Test: a real outage drill
- [ ] Document the outage playbook

## 9. NAS and storage expansion

- **Goal:** a separate NAS with mirrored drives for photos, documents and media. This revisits Option B.
- **Notes:** do it only if your data outgrows the data SSD. SSD prices are high in 2026, so check them.
- [ ] Research: 2-bay NAS options and drive prices
- [ ] Decision
- [ ] Budget
- [ ] Prepare: the migration plan and a verified backup
- [ ] Install and migrate the library
- [ ] Test: a drive failure drill
- [ ] Document, and update the backup plan

## 10. Local AI services

- **Goal:** a local language model for Assist, smart tagging in Paperless-ngx, or search over your documents and photos.
- **Notes:** it needs a strong graphics card or a lot of memory, and your mini PC is not sized for it. Revisit if you buy suitable hardware.
- [ ] Research: models and hardware needs
- [ ] Decision: whether it is worth a new machine
- [ ] Budget
- [ ] Install, only on dedicated hardware
- [ ] Test and document
