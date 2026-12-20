# Phase 2 extra services

Last updated: 2026-12-11

These services were chosen from `docs/common/ideas.md` on 2026-12-11. The local camera recorder (Frigate) and the local voice assistant were left out for now. Do these after the phase 1 checks pass, and one at a time. Check the current documentation for each tool before installing.

## 1. Paperless-ngx document archive

- **What:** scan or drop a PDF or photo into a folder, and Paperless-ngx reads the text (OCR), files it, and makes it searchable. Phone scanning apps or a network scanner can feed it. It can also read an email inbox for receipts.
- **Where:** container `paperless`. One source measured about 650 MB of idle memory. A Raspberry Pi 4 can run it, but OCR of large colour scans is slow, so use the mini PC. Plan half a day to a full day to set it up, then about quarterly upkeep.
- **Backups:** use Paperless-ngx's own exporter, and keep a copy on the backup drive. These documents cannot be replaced, so treat them like photos.
- [ ] Create the container and the `consume`, `media` and `export` folders
- [ ] Add the scanner or a phone scanning app, and the share from phase 1
- [ ] Run a test scan
- [ ] Schedule the export and add it to the backups

## 2. Energy monitoring

- **What:** measure your whole home or chosen circuits, and see the cost in Home Assistant's energy dashboard. It could also show the EV charging circuit.
- **Hardware:** a clamp-on monitor in the electrical panel. The Shelly EM family has an official local Home Assistant integration. Emporia's Vue 3 was listed at $199.99 with 16 branch sensors, but sources disagree on whether it is local or cloud, with some saying it needs flashing to ESPHome. An electrician is recommended for installation.
- **Safety:** panel work is dangerous and may need a permit. Do not do it yourself unless you are qualified. Do not use smart plugs for the EV charger.
- **Timing:** after the move, because you will not know the panel until then.
- [ ] Look at the new panel and choose the monitor
- [ ] Hire an electrician
- [ ] Add it to Home Assistant's energy dashboard

## 3. Home safety alerts

- **What:** alerts when the basement or garage drops near freezing (your Shelly temperature sensor can do this), when a door or the garage is left open, or when a smoke or CO alarm sounds, if the alarm can report to Home Assistant.
- **Rule:** never replace certified standalone alarms. Home Assistant only listens.
- [ ] Add freeze alerts for the basement and garage
- [ ] Add door-open and garage-open alerts
- [ ] Decide whether to add reporting alarms
- [ ] Route all of them through the alert plan in `docs/phase_1/operations.md`

## 4. Local HTTPS names with a reverse proxy

- **What:** a web gateway (Caddy or Nginx Proxy Manager, container `proxy`) that gives each service a proper `https://` address inside your home, with real certificates.
- **Needs:** a domain name you own (a small yearly cost, not checked), DNS-based certificates so you open no ports, and the local names from phase 1.
- **Note:** it adds moving parts and a renewal that can break. Skip it until the basics are stable.
- [ ] Buy a domain, if you go ahead
- [ ] Set up the container and DNS-based certificates
- [ ] Move services behind the proxy one at a time

## 5. Audiobooks, ebooks and podcasts

- **What:** servers such as Audiobookshelf (container `audiobookshelf`) for audiobooks and podcasts, and Kavita or Calibre-Web for ebooks and comics, with phone sync.
- **Limit:** only DRM-free files. Purchases locked to a store's app cannot be added. Phone sync works at home unless you add remote access.
- [ ] Create the container and the folders
- [ ] Add a few files and test on the phone
- [ ] Add the folders to the backups

## 6. Household apps

- **What:** a recipe and meal planner (Mealie, container `mealie`), a shared shopping list, and a home inventory (Homebox, container `homebox`) with serial numbers, receipts and warranties. The shopping list and recipes could show on the smart mirror.
- [ ] Create the containers
- [ ] Enter the inventory room by room, with photos of serial numbers and receipts
- [ ] Add them to the backups

## 7. Household wiki

- **What:** a small wiki (BookStack is one option, container `wiki`) for the household guide, appliance manuals, emergency steps and the "who to ask" list.
- **Note:** it duplicates the repo and the Claude Doc, so pick one master copy.
- [ ] Create the container
- [ ] Move the household guide in, and add emergency steps
- [ ] Decide the master copy

## 8. Private calendar and contacts

- **What:** a small calendar and contacts server (Radicale is one, container `radicale`) that your phone syncs with, instead of Google. The smart mirror could read it.
- **Limit:** with no remote access, your phone syncs only at home, so an appointment added away waits until you return. It works best after remote access (Tailscale) is added. Moving years of Google data is also work.
- [ ] Add remote access first, if you want away-from-home sync
- [ ] Create the container and a sync app on each phone
- [ ] Import the calendar and contacts, and keep Google as a backup until it is proven

## Capacity check

- [ ] Check Proxmox's memory and CPU use after each new service
- [ ] Plan for 32 GB of RAM if you run most of these, and note that the mini PC choice may need to allow upgrading
- [ ] Keep every service small and in its own container, so one problem does not stop the others

## See also

- `docs/phase_2/water-sensors.md` for leak sensors, which pair with the safety alerts in section 3
- `docs/common/sensor-plan.md` for sensor counts
- `docs/common/moving-plan.md` because energy monitoring waits for the new panel
