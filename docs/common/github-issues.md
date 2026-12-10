# GitHub issues and labels

Last updated: 2026-12-09

This turns the open items into GitHub issues, grouped by phase. No issues have been created yet. Use GitHub Issues and a Projects board for tracking. Both are free on GitHub Free, so no Jira is needed.

Labels `phase-1`, `phase-2` and `common` show which phase an issue belongs to. Phase 2 starts after the phase 1 checks pass.

## Create them automatically

1. Install the GitHub CLI: `winget install --id GitHub.cli -e`. Close and reopen PowerShell.
2. Sign in: `gh auth login` (choose GitHub.com and HTTPS).
3. From the repo folder, run `powershell -ExecutionPolicy Bypass -File .\scripts\create-issues.ps1`.

Run it **once**. Running it again creates duplicate issues. Labels are safe to repeat.

Or paste the issues below by hand: New issue, copy the title and body, add the labels.

## Add a Projects board

On GitHub, open the repo, then Projects, then New project, and choose Board. Add the issues, and use the columns Todo, Doing and Done. Issues labeled `waiting-on-hardware` or `moving` can sit in a Blocked column. You can also filter the board by the phase labels.

## Labels

| Label | Color | Meaning |
|---|---|---|
| `phase-1` | `#1D76DB` | Phase 1: basic server functionality |
| `phase-2` | `#534AB7` | Phase 2: adding functionality |
| `common` | `#6E7781` | Applies to every phase |
| `hardware` | `#0E8A16` | Buying or installing hardware |
| `network` | `#0075CA` | Router, DNS and addresses |
| `docs` | `#5319E7` | Documents and notes |
| `software` | `#BFD4F2` | Software setup |
| `security` | `#D93F0B` | Passwords, accounts and hardening |
| `backup` | `#FBCA04` | Backups and cold storage |
| `smart-home` | `#C2E0C6` | Home Assistant, sensors and displays |
| `media` | `#F9D0C4` | Jellyfin, music and the offline library |
| `photos` | `#FEF2C0` | Immich and the Google Photos move |
| `decision` | `#7057FF` | A choice to make |
| `learning` | `#006B75` | Reading and practice |
| `waiting-on-hardware` | `#CCCCCC` | Blocked until the hardware arrives |
| `moving` | `#B60205` | Depends on the move |

## Issues

## Common

### 1. Secure the GitHub account

Labels: `common`, `security`

Turn on two-factor authentication and keep the email address private.

- [ ] Two-factor authentication is on
- [ ] Recovery codes are saved in the password manager, not in git
- [ ] Commit email uses the GitHub noreply address

See `docs/common/ssh-setup.md` and `docs/common/password-manager.md`.

### 2. Set up a password manager

Labels: `common`, `security`

Pick one and set it up before creating the first server logins.

- [ ] Choose Bitwarden, Proton Pass or KeePassXC (`docs/common/password-manager.md`)
- [ ] Make a long master passphrase and write it down once, kept somewhere physically safe
- [ ] Turn on two-factor for the vault and keep recovery codes on paper
- [ ] Import browser passwords, then delete the browser copy and the export file
- [ ] Back up the vault to the external drive once it exists

### 3. Generate an SSH key and add it to GitHub

Labels: `common`, `security`

Follow `docs/common/ssh-setup.md`.

- [ ] Make an ed25519 key with a passphrase
- [ ] Save the passphrase in the password manager
- [ ] Add the public key to GitHub
- [ ] Test with `ssh -T git@github.com`
- [ ] Switch the repo remote to SSH

### 4. Review the open decisions in the architecture doc

Labels: `common`, `decision`, `docs`

- [ ] Read the open decisions in `docs/common/architecture.md`
- [ ] Settle each one or accept it as open
- [ ] Walk through the failure scenarios and note the gaps you care about

### 5. Moving: do the location-free tasks now and hold the rest

Labels: `common`, `moving`, `decision`

You are moving soon and do not know where yet. See `docs/common/moving-plan.md`.

- [ ] Do now: password manager, GitHub two-factor, SSH key, sensor label photos, music tagging, photo cleanup, study guide
- [ ] Hold: router and subnet, ISP and modem, eero decision, server placement, mirror wall spot, Marketplace alerts, Govee sensor placement
- [ ] Before the move: back up, commit and push, record settings, download radio backups, shut down cleanly
- [ ] Packing: carry the backup drive yourself, keep adapters and sticks together
- [ ] After the move: internet first, then the server, then the sensors
- [ ] If moving outside North America, check the Z-Wave region

## Phase 1: basic server functionality

### 6. Photograph sensor labels into the password manager

Labels: `phase-1`, `smart-home`, `security`

Do this before pairing anything.

- [ ] Photograph the box and label of the Shelly BLU H&T ZB
- [ ] Photograph the box and label of the Shelly Wave Plug US, including the Z-Wave DSK label with the 5-digit PIN
- [ ] Store the photos in the password manager. Never commit PINs, QR codes or DSKs to git
- [ ] Do not pair either device to anything else yet
- [ ] Remember: never use the Wave Plug with an EV charger

### 7. Record the eero model, subnet and DHCP range

Labels: `phase-1`, `network`, `docs`, `moving`

Fill in the router facts in `docs/phase_1/network-plan.md`. The subnet will probably change after the move, so redo this at the new place.

- [ ] eero model
- [ ] Home subnet (first three numbers of any device address)
- [ ] DHCP range
- [ ] Confirm the modem is modem-only, with no router or Wi-Fi of its own

### 8. Find the eero rental fee and decide about buying

Labels: `phase-1`, `network`, `decision`

Owning is a cost question, not a technical one.

- [ ] Find the monthly equipment fee on the bill
- [ ] Work out the break-even: purchase price divided by the monthly fee
- [ ] Decide after the server and UPS are running

See `docs/phase_1/network-plan.md`, section Rented gear.

### 9. Fill in device rooms and agree the naming scheme

Labels: `phase-1`, `docs`, `smart-home`

- [ ] Add the room for each device in `docs/common/devices.md`
- [ ] Review the room and device names in `docs/common/naming-scheme.md`
- [ ] Commit the changes

### 10. Plan address reservations

Labels: `phase-1`, `network`, `docs`, `moving`

Do this after the eero details are recorded, at the new place.

- [ ] Fill in the address table in `docs/phase_1/network-plan.md`
- [ ] Reserve addresses in the eero app after each device has connected once

### 11. Read the Home Assistant study guide and take the quiz

Labels: `phase-1`, `learning`

- [ ] Read `docs/phase_1/home-assistant-study-guide.md`
- [ ] Answer the six quiz questions without looking

### 12. Set up Marketplace and eBay alerts

Labels: `phase-1`, `hardware`, `moving`

Follow `docs/phase_1/marketplace-shopping.md`. Listings are local, so set the alerts after the move, around the new location.

- [ ] Save searches for the mini PC models on the shortlist
- [ ] Turn on notifications in Facebook and eBay
- [ ] Open the app every day or two, because Facebook alerts are not always immediate

### 13. Check the photo library size and clean up

Labels: `phase-1`, `photos`

- [ ] Check the size in Google Photos or Takeout, to confirm the 1 TB estimate
- [ ] Delete obvious junk and duplicates
- [ ] Do not start a full Takeout until the data SSD and backup drive exist

### 14. Choose the mini PC

Labels: `phase-1`, `hardware`, `decision`

Check each candidate against this list (`docs/phase_1/marketplace-shopping.md`, section on mini PCs).

- [ ] 16 GB RAM or more, ideally upgradable
- [ ] At least 4 USB ports, a couple of them USB 2.0 if possible (5 if you add a radio dongle for the water sensors)
- [ ] Ethernet
- [ ] Intel integrated graphics (no F suffix on desktop-class chips)
- [ ] Includes a system SSD of 500 GB or more
- [ ] A free 2.5 inch SATA bay, or a second M.2 slot
- [ ] Power adapter included
- [ ] Price fits the $1,200 ceiling together with the drives, UPS and sticks

### 15. Buy the 4 TB data SSD and the hard drive

Labels: `phase-1`, `hardware`, `backup`, `decision`

Decide against live prices. SSD prices are very high in late 2026.

- [ ] Data SSD, 4 TB: SATA is about $320 to $330, NVMe $550 to $1,000
- [ ] Hard drive, 4 TB, for backups and the cold copy: about $80 to $110
- [ ] Format any external drive as exFAT, NTFS or ext4, not FAT32

See `docs/phase_2/offline-library.md`.

### 16. Buy a UPS

Labels: `phase-1`, `hardware`

- [ ] Line-interactive, 600 to 850 VA, pure sine wave, with a USB data port
- [ ] Plug in the server, eero and modem
- [ ] Set up NUT for automatic shutdown after the server is running

### 17. Buy the Zigbee and Z-Wave sticks and extension cables

Labels: `phase-1`, `hardware`, `smart-home`

- [ ] Zigbee stick (Home Assistant Connect ZBT-2 or similar)
- [ ] Z-Wave stick, US version (Home Assistant Connect ZWA-2 or similar)
- [ ] Two short USB extension cables, to keep the sticks away from USB 3 ports

### 18. Server day: install Proxmox and the core services

Labels: `phase-1`, `software`, `waiting-on-hardware`

Follow `docs/phase_1/server-day-checklist.md` from the top, one step at a time.

- [ ] BIOS settings
- [ ] Proxmox
- [ ] Pi-hole
- [ ] Home Assistant
- [ ] Immich
- [ ] Forgejo
- [ ] Backups and power
- [ ] Final checks

### 19. Pair the two Shelly devices

Labels: `phase-1`, `smart-home`, `waiting-on-hardware`

- [ ] Pair the Shelly BLU H&T ZB over Zigbee
- [ ] Pair the Shelly Wave Plug US over Z-Wave, using the DSK PIN from the password manager
- [ ] Name the devices and areas with `docs/common/naming-scheme.md`
- [ ] Download a backup of each radio network

### 20. Switch the eero DNS to Pi-hole and test the streaming apps

Labels: `phase-1`, `network`, `waiting-on-hardware`

- [ ] Test Pi-hole from one PC first by setting its own DNS
- [ ] Set the eero Custom DNS to Pi-hole, with a fallback, when nobody is online
- [ ] Open each streaming app on the TV and check it works
- [ ] Allowlist any blocked domain, or turn Custom DNS off to go back

### 21. Set up backups and run the restore drills

Labels: `phase-1`, `backup`, `waiting-on-hardware`

- [ ] Schedule Proxmox backups to the external drive
- [ ] Back up photos to the external drive
- [ ] Restore a VM to a test VM
- [ ] Restore a few sample photos
- [ ] Run the power, eero reboot and DNS fallback drills (`docs/common/architecture.md`)

### 22. Move photos from Google Photos to Immich

Labels: `phase-1`, `photos`, `waiting-on-hardware`

Only after the backup drive exists.

- [ ] Import a small test batch first
- [ ] Check dates, albums and video playback
- [ ] Import the rest from Google Takeout
- [ ] Confirm the photos are on the data SSD and the backup drive
- [ ] Delete from Google last

## Phase 2: adding functionality

### 23. Check the music: size, formats, tags and folders

Labels: `phase-2`, `media`

About 150 GB of music is the starting Jellyfin library.

- [ ] Confirm the size and the mix of MP3 and FLAC
- [ ] Check and fix tags and cover art (MusicBrainz Picard is a free tagger)
- [ ] Arrange folders as `Artist / Album / 01 - Track`

See `docs/phase_2/media-library.md`.

### 24. Find the Samsung TV model year and check for the Jellyfin app

Labels: `phase-2`, `media`

- [ ] Find the model code (Settings, Support, About This TV) and confirm the year
- [ ] Search the TV app store for Jellyfin
- [ ] If the TV is 2020 or older, choose between sideloading and a streaming device

See `docs/phase_2/media-library.md`.

### 25. Check the internet plan for data caps

Labels: `phase-2`, `network`, `media`

Large downloads are coming: English Wikipedia is about 127 GB, plus maps.

- [ ] Check whether the plan has a monthly cap
- [ ] If it does, plan the downloads across months

### 26. Set up Jellyfin with the music library

Labels: `phase-2`, `media`, `waiting-on-hardware`

Follow the Jellyfin section of `docs/phase_2/phase-2-checklist.md`.

- [ ] Create the `jellyfin` container or VM with a fixed address
- [ ] Copy a small batch of music and test playback
- [ ] Keep automatic port mapping (UPnP) off
- [ ] Include the Jellyfin VM and the music in the backups

### 27. Download Wikipedia and maps, record checksums, make the cold copy

Labels: `phase-2`, `media`, `backup`, `waiting-on-hardware`

Follow `docs/phase_2/offline-library.md`.

- [ ] English Wikipedia with pictures, and the no-pictures version for the phone
- [ ] Maps for the United States and Canada, and the world if affordable
- [ ] Record SHA-256 checksums and commit `manifest.csv`
- [ ] Copy everything to the hard drive and store it safely
- [ ] Set reminders: refresh yearly, check the drive every 6 to 12 months

### 28. Water sensors: identify the Govee models you own or plan to buy

Labels: `phase-2`, `smart-home`, `decision`

Reserved space. See `docs/phase_2/water-sensors.md`.

- [ ] Write down the sensor model numbers (for example H5054 or H5058)
- [ ] Write down the gateway model (for example H5040 or H5043)
- [ ] Record them in `docs/common/devices.md`
- [ ] Decide how many sensors and where they will go

### 29. Water sensors: choose the Home Assistant route

Labels: `phase-2`, `smart-home`, `decision`

Options in `docs/phase_2/water-sensors.md`.

- [ ] A: community cloud integration (easiest, uses Govee's cloud)
- [ ] B: local rtl_433 radio dongle with MQTT (local, more setup, 433 MHz models)
- [ ] C: official Govee Bluetooth integration (check the supported list)
- [ ] D: Zigbee or Z-Wave leak sensors instead (fully local)
- [ ] Verify the route against the current documentation for your exact model before buying

### 30. Water sensors: place, test and set up layered alerts

Labels: `phase-2`, `smart-home`, `waiting-on-hardware`

- [ ] Place sensors by the water heater, washer, dishwasher, sinks and lowest point of the basement
- [ ] Test each with a wet finger
- [ ] Keep the gateway's own alerts as one layer
- [ ] Add a Home Assistant automation as a second layer
- [ ] Add a local audible alarm
- [ ] Reserve an address for the gateway
- [ ] Record the battery type and replacement date

### 31. Buy the displays last

Labels: `phase-2`, `hardware`, `smart-home`, `waiting-on-hardware`

Only after Home Assistant is running and the sensors are paired.

- [ ] Control tablet (check the Marketplace checklist in the plan)
- [ ] Information display (e-ink, ESP32 panel or a read-only tablet)

### 32. Identify the spare Ubiquiti gear and decide about phase 2

Labels: `phase-2`, `network`, `hardware`, `decision`

Found a Ubiquiti EdgeRouter X, a round access point and a PoE injector (2026-12-08). Not part of the first build.

- [ ] Read the model name on the underside of the access point
- [ ] Read the output voltage on the PoE injector and each power adapter (24 V versus 48 V), and match adapters to devices
- [ ] Check the current controller software requirements for the access point model
- [ ] Before connecting anything: factory reset and update the firmware
- [ ] Decide whether to use it later (replace the eero, VLANs, per-device Pi-hole stats)

Do not plug the wrong adapter into a device. See `docs/phase_1/network-plan.md` and `docs/common/devices.md`.

### 33. Smart mirror: decide the wall spot, size and orientation

Labels: `phase-2`, `decision`, `smart-home`, `moving`

- [ ] Pick the spot and measure width, height and depth (after the move)
- [ ] Choose portrait or landscape (probably portrait)
- [ ] Confirm a power outlet and a route for a network cable

See `docs/phase_2/smart-mirror.md`.

### 34. Smart mirror: reuse or buy the display

Labels: `phase-2`, `hardware`, `smart-home`

- [ ] Check for a spare monitor or TV
- [ ] Check brightness in the spec sheet (300 nits or more)
- [ ] Check for dead pixels and an HDMI input

See `docs/phase_2/smart-mirror-shopping-list.md`.

### 35. Smart mirror: buy the mirror material

Labels: `phase-2`, `hardware`, `smart-home`

- [ ] Choose film, acrylic, glass or glass smart mirror
- [ ] Order to the visible screen area plus 2 cm on each side
- [ ] Do not join two pieces
- [ ] If using a thrift store frame, remember a regular mirror is opaque, so replace the glass

### 36. Smart mirror: buy the Raspberry Pi kit

Labels: `phase-2`, `hardware`, `smart-home`

- [ ] Raspberry Pi 5 (1 GB) at about $45, or Pi 4 (2 GB) at about $67.50
- [ ] Official power supply
- [ ] 32 GB or larger microSD card
- [ ] Case with heat sink
- [ ] micro-HDMI to HDMI cable
- [ ] Ethernet cable

Check current prices, because Pi prices have risen in 2026.

### 37. Smart mirror: buy the frame, backing and mounting hardware

Labels: `phase-2`, `hardware`, `smart-home`

- [ ] Frame deep enough for the display and airflow
- [ ] Matte black backing
- [ ] Spacers or foam tape
- [ ] Heavy-duty wall anchors rated well above the weight, and a French cleat or brackets
- [ ] Cable cover or clips

### 38. Smart mirror: deploy the MagicMirror container

Labels: `phase-2`, `software`, `smart-home`, `waiting-on-hardware`

- [ ] Create the `magicmirror` container with a fixed address
- [ ] Check the page from a PC on the home network
- [ ] Commit a `config.example.js` to git, with no secrets

### 39. Smart mirror: set up the web data

Labels: `phase-2`, `software`, `smart-home`, `waiting-on-hardware`

- [ ] Private calendar link (iCal). Keep it secret
- [ ] Weather module, and an API key if the provider needs one
- [ ] A few news feeds
- [ ] Store the link and keys in the password manager, never in git

### 40. Smart mirror: kiosk browser, screen schedule and tests

Labels: `phase-2`, `software`, `smart-home`, `waiting-on-hardware`

- [ ] Pi starts a fullscreen browser pointed at the server page at boot
- [ ] Screen turns off at night
- [ ] Test the server-off case
- [ ] Test the internet-down case
- [ ] Mount and tidy the cables

### 41. Remote access with Tailscale (optional)

Labels: `phase-2`, `security`, `decision`

Only after the system has run at home for a few weeks. See the remote access section of `docs/phase_2/phase-2-checklist.md`.

- [ ] Decide what you want to reach while away (Home Assistant, photos, music)
- [ ] Create a Tailscale account with two-factor
- [ ] Keep every router port closed
- [ ] Update the security notes and `docs/common/architecture.md` (D8)
