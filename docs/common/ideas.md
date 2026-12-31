# Ideas to consider: ten more for phase 1, ten more for phase 2

Last updated: 2026-12-11 (decisions recorded)

These are common homelab and smart-home functions. On 2026-12-11 you chose to add all of them to the plan **except** local camera recording (P2-2) and the local voice assistant (P2-3), which are parked. The accepted ideas are now in `docs/phase_1/operations.md` (phase 1) and `docs/phase_2/extra-services.md` (phase 2), with decisions D21 to D37 in the architecture.

How to read each idea:

- **What:** what it does.
- **Why for you:** how it fits your setup.
- **Needs:** hardware, software and effort.
- **Watch out:** the catch.
- **My take:** a suggestion. It is only a suggestion.

Prices and details come from December 2026 searches where noted. Everything else is from general knowledge, so check the current documentation before relying on it.

## Summary

| # | Phase 1 idea | Effort | My take |
|---|---|---|---|
| P1-1 | Uptime monitoring | Low | Include |
| P1-2 | Alert routing | Low | Include |
| P1-3 | Hardening baseline | Low to medium | Include |
| P1-4 | Drive and server health monitoring | Low | Include |
| P1-5 | Backup retention, verification and a recovery kit | Medium | Include |
| P1-6 | Config export to git | Medium | Include |
| P1-7 | File share and PC backup | Medium | Maybe |
| P1-8 | Local DNS names and a household start page | Low | Include |
| P1-9 | Home Assistant basics pack | Low to medium | Include |
| P1-10 | Immich family setup | Low | Include |

| # | Phase 2 idea | Effort | My take |
|---|---|---|---|
| P2-1 | Paperless-ngx document archive | Medium | Include |
| P2-2 | Local camera recording (Frigate) | High | Later |
| P2-3 | Local voice assistant | Medium | Maybe |
| P2-4 | Energy monitoring | Medium, panel work | Maybe |
| P2-5 | Home safety alerts (freeze, smoke and CO listeners, doors) | Low to medium | Include |
| P2-6 | Local HTTPS names with a reverse proxy | Medium | Maybe |
| P2-7 | Audiobooks, ebooks and podcasts | Low | Maybe |
| P2-8 | Household apps: recipes, shopping list, inventory | Low | Maybe |
| P2-9 | Household wiki | Low | Maybe |
| P2-10 | Private calendar and contacts | Medium | Later |

## Phase 1: ten more ideas

### P1-1. Uptime monitoring

- **What:** a small dashboard that checks whether Pi-hole, Home Assistant, Immich, Proxmox and the internet are up, and tells you when something stops. Uptime Kuma is a common free choice.
- **Why for you:** the server is a single point of failure for DNS, so you want to know fast when it is down. It can also log internet outages, which helps when you change provider after the move.
- **Needs:** a tiny container. Low CPU. A decision on where alerts go (P1-2).
- **Watch out:** it cannot alert you if the server itself is off, so pair it with a check from outside the box, such as your phone noticing the internet is out.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-2. Alert routing

- **What:** one place that decides how an alert reaches you: a Home Assistant phone notification, email, or a self-hosted notification server such as ntfy.
- **Why for you:** backups failing, a drive warning, the UPS on battery, and later a water leak all need a dependable route. A phone push notification is not fully local, because it goes through your phone's push service.
- **Needs:** a decision, plus a small container if you pick ntfy. On an iPhone, instant delivery may go through ntfy's public relay, so check how that fits your local-first goal.
- **Watch out:** if Home Assistant is the only alerting path, a Home Assistant failure silences everything.
- **My take:** include, and use more than one path for important alerts.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-3. Hardening baseline

- **What:** a short list of basic security steps. Turn on two-factor sign-in for the Proxmox web page, use SSH keys and turn off password login, use a non-root admin user, turn on the Proxmox firewall, and turn on automatic security updates for the guests.
- **Why for you:** no outside access is already a strong start. This covers the attacker who gets onto your Wi-Fi, or a bad device.
- **Needs:** an afternoon, and your SSH key from `docs/common/ssh-setup.md`.
- **Watch out:** a wrong firewall rule can lock you out. Take a snapshot first and keep the console reachable.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-4. Drive and server health monitoring

- **What:** SMART health checks for the SSDs and the hard drive, temperature alerts, and UPS event alerts (on battery, battery low, back to mains).
- **Why for you:** you said you worry about drives deteriorating. This turns the worry into alerts.
- **Needs:** Proxmox's built-in SMART view, plus a schedule for the alerts and for NUT's UPS events.
- **Watch out:** SMART is a hint, not a guarantee. Drives can fail with no warning, so backups still matter.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-5. Backup retention, verification and a recovery kit

- **What:** scheduled backups with a retention rule (for example daily for a week, weekly for a month), automatic verification, a success or failure alert, and a quarterly restore test on the calendar. Add a printed recovery sheet: where the vault and keys are, the Proxmox installer USB, and the steps to restore.
- **Why for you:** you have a single data SSD with no mirror, so the backups carry the weight. Untested backups are the usual failure.
- **Needs:** the external hard drive from the plan, and a calendar reminder.
- **Watch out:** a backup drive that stays plugged in is not safe from ransomware or a mistake. Keep it unplugged between runs, as the plan says.
- **My take:** include. This is the most important idea on the list.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-6. Config export to git

- **What:** an automatic nightly export of the non-secret configs into your repo: Home Assistant YAML, Pi-hole's settings export, and Proxmox and container settings.
- **Why for you:** your repo already holds docs. This makes it hold the working configuration too, so a rebuild takes less memory and fewer clicks.
- **Needs:** a small script and a Forgejo or GitHub token. A careful `.gitignore`.
- **Watch out:** secrets leaking into git. Export only what is safe and keep `secrets.yaml` out. Test with a private repo first.
- **My take:** include, after the basics work.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-7. File share and PC backup

- **What:** a network folder on the server (SMB) that your Windows PC can use, plus automatic backup of your documents with Windows File History or a tool such as restic.
- **Why for you:** you use a Windows PC and git, but your documents and downloads are not backed up. This also makes a place for a scanner to drop files for P2-1.
- **Needs:** a small container that runs Samba, and space on the data SSD or the backup drive.
- **Watch out:** this adds data to protect. It also is not a replacement for the three-copy rule for photos.
- **My take:** maybe. Useful if you have documents you cannot lose.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-8. Local DNS names and a household start page

- **What:** friendly addresses such as `immich.home.arpa` instead of an IP number, set in Pi-hole's local DNS list, plus a simple start page (Homepage is one option) with links to every service.
- **Why for you:** the household guide says to ask you for everything. A start page lets others open the right thing. It also hides address changes after the move.
- **Needs:** Pi-hole local DNS entries and a tiny container. Use the reserved `home.arpa` name for home networks.
- **Watch out:** with the eero, devices reach Pi-hole through the eero, so test names from every device type.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-9. Home Assistant basics pack

- **What:** a few useful automations that need only what you already own: phone presence (home or away), a low-battery alert for every sensor, an energy dashboard fed by the Wave Plug's power metering, and a "leaving" or "goodnight" scene.
- **Why for you:** your two sensors will otherwise do very little. This makes them useful on day one.
- **Needs:** the Home Assistant mobile app on your phone, and the Shelly sensors paired.
- **Watch out:** presence detection depends on phone location permissions. Test it before you rely on it for anything that matters.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

### P1-10. Immich family setup

- **What:** separate accounts for each person in the household, partner sharing and shared albums, Wi-Fi-only upload rules on each phone, and a written import procedure for Google Takeout.
- **Why for you:** the photo move is a core goal, and the household guide assumes everyone uses it.
- **Needs:** the Immich VM, each person's phone, and the backup drive in place before importing.
- **Watch out:** deleting photos in the app can remove them for others who share the library. Agree a rule first.
- **My take:** include.
- **Decision:** Included in phase 1 on 2026-12-11. See `docs/phase_1/operations.md`.

## Phase 2: ten more ideas

### P2-1. Paperless-ngx document archive

- **What:** scan or drop a PDF or photo into a folder, and Paperless-ngx reads the text (OCR), files it, and makes it searchable. Phone scanning apps or a network scanner can feed it. It can also read an email inbox for receipts.
- **Why for you:** you are moving, and taxes, warranties and manuals are easy to lose. Your documents stay on your own hardware.
- **Needs:** a few containers. One source measured about 650 MB of idle memory. A Raspberry Pi 4 will run it, but OCR of large colour scans is slow, so a mini PC is better. Setup is roughly half a day to a full day, then about quarterly upkeep.
- **Watch out:** backups are where document systems fail. Use Paperless-ngx's own exporter, and keep a copy on the backup drive. These are documents you cannot replace, so give them the same care as photos.
- **My take:** include.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-2. Local camera recording (Frigate)

- **What:** an open-source recorder for IP cameras with object detection (person, car), working with Home Assistant. Everything stays in your house.
- **Why for you:** a cloud-free alternative to subscription cameras.
- **Needs:** cameras (PoE and wired are best), storage, and a processor with hardware video decoding. Frigate's current advice is a modern Intel mini PC using OpenVINO, and Coral accelerators are no longer recommended for most new installs. One user got about 30 days of continuous recording for 12 cameras on a purpose-sized drive.
- **Watch out:** video fills drives fast, so keep it off the photo SSD. One community user reported that camera trouble on the same machine made their Zigbee network unreliable, so keep Frigate in its own VM and watch your radios. Cameras raise privacy questions for neighbors and visitors.
- **My take:** later. It is the biggest item on the list.
- **Decision:** Parked on 2026-12-11, and now a phase 4 candidate. See `docs/phase_4/phase-4-overview.md`.

### P2-3. Local voice assistant

- **What:** talk to your home ("turn off the lights") using Home Assistant's Assist, with speech handled in your house. The Voice Preview Edition speaker is $59 at its recommended price.
- **Why for you:** a private alternative to cloud assistants.
- **Needs:** the speaker, and a fast enough server. Fully local speech recognition is recommended on an Intel N100 or better. A lighter "Focused Local" mode handles limited commands on weaker hardware.
- **Watch out:** it is labelled a preview, and speech quality depends on your hardware and language. It also shares the server with everything else.
- **My take:** maybe. Fun, but not essential.
- **Decision:** Parked on 2026-12-11, and now a phase 4 candidate. See `docs/phase_4/phase-4-overview.md`.

### P2-4. Energy monitoring

- **What:** measure your whole home or chosen circuits, and see the cost in Home Assistant's energy dashboard.
- **Why for you:** you own an EV charger circuit, so you could see charging load. The Wave Plug already meters one plug.
- **Needs:** a clamp-on monitor in the electrical panel. The Shelly EM family has an official local Home Assistant integration. Emporia's Vue 3 was listed at $199.99 with 16 branch sensors, but sources disagree on whether it is local or cloud, with some saying it needs flashing to ESPHome. An electrician is recommended for installation.
- **Watch out:** panel work is dangerous and may need a permit. Do not do it yourself unless you are qualified. Do not use smart plugs for the EV charger.
- **My take:** maybe, after the move, because you will not know the panel until then.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-5. Home safety alerts

- **What:** alerts when a basement or garage drops near freezing (your Shelly temperature sensor can do this), when a door or garage is left open, or when a smoke or CO alarm sounds, if the alarm can report to Home Assistant.
- **Why for you:** it adds to the water leak plan. Freezing and open doors are common causes of damage.
- **Needs:** the sensors you already own, plus door and window sensors on your Zigbee or Z-Wave radios.
- **Watch out:** never replace certified standalone smoke and CO alarms. Home Assistant should only listen to them.
- **My take:** include.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-6. Local HTTPS names with a reverse proxy

- **What:** a web gateway (Caddy or Nginx Proxy Manager) that gives each service a proper `https://` address inside your home, with real certificates.
- **Why for you:** some phone apps and browsers prefer HTTPS, and it pairs with P1-8's friendly names. It also helps later if you add Tailscale.
- **Needs:** a domain name you own (a small yearly cost, not checked), DNS-based certificates so you open no ports, and a container.
- **Watch out:** this adds moving parts and a renewal that can break. Skip it until the basics are stable.
- **My take:** maybe.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-7. Audiobooks, ebooks and podcasts

- **What:** servers such as Audiobookshelf (audiobooks and podcasts) and Kavita or Calibre-Web (ebooks and comics) that sync to your phone.
- **Why for you:** it extends the Jellyfin idea to files you already own. It is small, like your music.
- **Needs:** a container and a folder of DRM-free files.
- **Watch out:** purchases locked to a store's app cannot be added. Phone sync works at home unless you add remote access.
- **My take:** maybe. Only if you own such files.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-8. Household apps: recipes, shopping list, inventory

- **What:** a recipe and meal planner (Mealie), a shared shopping list, and a home inventory (Homebox) with serial numbers, receipts and warranties.
- **Why for you:** the inventory helps with insurance and the move. The shopping list and recipes could show on the smart mirror.
- **Needs:** two small containers and a bit of data entry.
- **Watch out:** the work is mostly typing the data in. Phone sync works at home unless you add remote access.
- **My take:** maybe.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-9. Household wiki

- **What:** a small wiki (BookStack is one option) for the household guide, appliance manuals, emergency steps and the "who to ask" list.
- **Why for you:** it keeps the plain-language guide in one searchable place that others can open without asking you.
- **Needs:** a container and an afternoon to move the guide in.
- **Watch out:** it duplicates the repo and the Claude Doc, so pick one master copy.
- **My take:** maybe.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

### P2-10. Private calendar and contacts

- **What:** a small calendar and contacts server (Radicale is one) that your phone syncs with, instead of Google. The smart mirror could read it.
- **Why for you:** another cloud service moved home.
- **Needs:** a container, and a sync app on each phone.
- **Watch out:** with no remote access, your phone syncs only at home, so an appointment added away from home waits until you return. That makes it awkward until you add Tailscale. Migrating years of Google data is also work.
- **My take:** later, after remote access.
- **Decision:** Included in phase 2 on 2026-12-11. See `docs/phase_2/extra-services.md`.

## Considered and left out

- **Plex and media-automation tools:** you chose Jellyfin, and automated media-fetching tools raise legal problems.
- **Nextcloud:** capable, but heavy. Syncthing (P1-7) and the ideas above cover most of what it would do for you.
- **A local AI chatbot:** needs a strong graphics card or a lot of memory. Your mini PC is not sized for it.
- **Vaultwarden and Tailscale:** already in the plan as later options.

## What happened

All ideas were accepted except P2-2 and P2-3. New ideas can be added here in the same format.

## Added later by you

| Idea | Phase | Where it went |
|---|---|---|
| Sensors per room | Common | `docs/common/sensor-plan.md` |
| Network and Wi-Fi performance | Phase 2 | `docs/phase_2/network-performance.md` |
| Live info dashboard (sports, news, interests) | Phase 3 | `docs/phase_3/info-dashboard.md` |
| Soil moisture and garden sensors | Phase 3 | `docs/phase_3/garden-sensors.md` |
| Christmas tree and exterior lights | Phase 3 | `docs/phase_3/christmas-tree.md` and `docs/phase_3/exterior-lights.md` |
| Govee water leak sensors | Phase 2 | `docs/phase_2/water-sensors.md` |
| More phase 3 and phase 4 ideas, ranked, all included | Phase 3 and 4 | `docs/common/ideas-phase-3-4.md` |
| Now playing display | Phase 3 | `docs/phase_3/now-playing-display.md` |
| Record player recognition | Phase 3 | `docs/phase_3/vinyl-recognition.md` |
