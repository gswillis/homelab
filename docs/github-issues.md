# GitHub issues and labels

Last updated: 2026-12-08

This turns the open items in the README tracker into GitHub issues. Use GitHub Issues and a Projects board for tracking. Both are free on GitHub Free, so no Jira is needed.

## Create them automatically

1. Install the GitHub CLI: `winget install --id GitHub.cli -e`. Close and reopen PowerShell.
2. Sign in: `gh auth login` (choose GitHub.com and HTTPS).
3. From the repo folder, run `powershell -ExecutionPolicy Bypass -File .\scripts\create-issues.ps1`.

Run it **once**. Running it again creates duplicate issues. Labels are safe to repeat.

Or paste the issues below by hand: New issue, copy the title and body, add the labels.

## Add a Projects board

On GitHub, open the repo, then Projects, then New project, and choose Board. Add the issues, and use the columns Todo, Doing and Done. Issues labeled `waiting-on-hardware` can sit in a Blocked column.

## Labels

| Label | Color | Meaning |
|---|---|---|
| `hardware` | `#0E8A16` | Buying or installing hardware |
| `network` | `#1D76DB` | Router, DNS and addresses |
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

## Issues

### 1. Secure the GitHub account

Labels: `security`

Turn on two-factor authentication and keep the email address private.

- [ ] Two-factor authentication is on
- [ ] Recovery codes are saved in the password manager, not in git
- [ ] Commit email uses the GitHub noreply address

See `docs/ssh-setup.md` and `docs/password-manager.md`.

### 2. Set up a password manager

Labels: `security`

Pick one and set it up before creating the first server logins.

- [ ] Choose Bitwarden, Proton Pass or KeePassXC (`docs/password-manager.md`)
- [ ] Make a long master passphrase and write it down once, kept somewhere physically safe
- [ ] Turn on two-factor for the vault and keep recovery codes on paper
- [ ] Import browser passwords, then delete the browser copy and the export file
- [ ] Back up the vault to the external drive once it exists

### 3. Photograph sensor labels into the password manager

Labels: `smart-home`, `security`

Do this before pairing anything.

- [ ] Photograph the box and label of the Shelly BLU H&T ZB
- [ ] Photograph the box and label of the Shelly Wave Plug US, including the Z-Wave DSK label with the 5-digit PIN
- [ ] Store the photos in the password manager. Never commit PINs, QR codes or DSKs to git
- [ ] Do not pair either device to anything else yet
- [ ] Remember: never use the Wave Plug with an EV charger (`docs/devices.md`)

### 4. Record the eero model, subnet and DHCP range

Labels: `network`, `docs`

Fill in the router facts in `docs/network-plan.md`.

- [ ] eero model
- [ ] Home subnet (first three numbers of any device address)
- [ ] DHCP range
- [ ] Confirm the modem is modem-only, with no router or Wi-Fi of its own

### 5. Find the eero rental fee and decide about buying

Labels: `network`, `decision`

Owning is a cost question, not a technical one.

- [ ] Find the monthly equipment fee on the bill
- [ ] Work out the break-even: purchase price divided by the monthly fee
- [ ] Decide after the server and UPS are running

See `docs/network-plan.md`, section Rented gear.

### 6. Fill in device rooms and agree the naming scheme

Labels: `docs`, `smart-home`

- [ ] Add the room for each device in `docs/devices.md`
- [ ] Review the room and device names in `docs/naming-scheme.md`
- [ ] Commit the changes

### 7. Plan address reservations

Labels: `network`, `docs`

Do this after the eero details are recorded.

- [ ] Fill in the address table in `docs/network-plan.md`
- [ ] Reserve addresses in the eero app after each device has connected once

### 8. Find the Samsung TV model year and check for the Jellyfin app

Labels: `media`

- [ ] Find the model code (Settings, Support, About This TV) and confirm the year
- [ ] Search the TV app store for Jellyfin
- [ ] If the TV is 2020 or older, choose between sideloading and a streaming device

See `docs/media-library.md`.

### 9. Read the Home Assistant study guide and take the quiz

Labels: `learning`

- [ ] Read `docs/home-assistant-study-guide.md`
- [ ] Answer the six quiz questions without looking

### 10. Generate an SSH key and add it to GitHub

Labels: `security`

Follow `docs/ssh-setup.md`.

- [ ] Make an ed25519 key with a passphrase
- [ ] Save the passphrase in the password manager
- [ ] Add the public key to GitHub
- [ ] Test with `ssh -T git@github.com`
- [ ] Switch the repo remote to SSH

### 11. Set up Marketplace and eBay alerts

Labels: `hardware`

Follow `docs/marketplace-shopping.md`.

- [ ] Save searches for the mini PC models on the shortlist
- [ ] Turn on notifications in Facebook and eBay
- [ ] Open the app every day or two, because Facebook alerts are not always immediate

### 12. Check the photo library size and clean up

Labels: `photos`

- [ ] Check the size in Google Photos or Takeout, to confirm the 1 TB estimate
- [ ] Delete obvious junk and duplicates
- [ ] Do not start a full Takeout until the data SSD and backup drive exist

### 13. Check the music: size, formats, tags and folders

Labels: `media`

About 150 GB of music is the starting Jellyfin library.

- [ ] Confirm the size and the mix of MP3 and FLAC
- [ ] Check and fix tags and cover art (MusicBrainz Picard is a free tagger)
- [ ] Arrange folders as `Artist / Album / 01 - Track`

See `docs/media-library.md`.

### 14. Check the internet plan for data caps

Labels: `network`, `media`

Large downloads are coming: English Wikipedia is about 127 GB, plus maps.

- [ ] Check whether the plan has a monthly cap
- [ ] If it does, plan the downloads across months

### 15. Review the open decisions in the architecture doc

Labels: `decision`, `docs`

- [ ] Read the open decisions in `docs/architecture.md`
- [ ] Settle each one or accept it as open
- [ ] Walk through the failure scenarios and note the gaps you care about

### 16. Choose the mini PC

Labels: `hardware`, `decision`

Check each candidate against this list (`docs/marketplace-shopping.md`, section on mini PCs).

- [ ] 16 GB RAM or more, ideally upgradable
- [ ] At least 4 USB ports, a couple of them USB 2.0 if possible
- [ ] Ethernet
- [ ] Intel integrated graphics (no F suffix on desktop-class chips)
- [ ] Includes a system SSD of 500 GB or more
- [ ] A free 2.5 inch SATA bay, or a second M.2 slot
- [ ] Power adapter included
- [ ] Price fits the $1,200 ceiling together with the drives, UPS and sticks

### 17. Buy the 4 TB data SSD and the hard drive

Labels: `hardware`, `backup`, `decision`

Decide against live prices. SSD prices are very high in late 2026.

- [ ] Data SSD, 4 TB: SATA is about $320 to $330, NVMe $550 to $1,000
- [ ] Hard drive, 4 TB, for backups and the cold copy: about $80 to $110
- [ ] Format any external drive as exFAT, NTFS or ext4, not FAT32

See `docs/offline-library.md`.

### 18. Buy a UPS

Labels: `hardware`

- [ ] Line-interactive, 600 to 850 VA, pure sine wave, with a USB data port
- [ ] Plug in the server, eero and modem
- [ ] Set up NUT for automatic shutdown after the server is running

### 19. Buy the Zigbee and Z-Wave sticks and extension cables

Labels: `hardware`, `smart-home`

- [ ] Zigbee stick (Home Assistant Connect ZBT-2 or similar)
- [ ] Z-Wave stick, US version (Home Assistant Connect ZWA-2 or similar)
- [ ] Two short USB extension cables, to keep the sticks away from USB 3 ports

### 20. Buy the displays last

Labels: `hardware`, `smart-home`, `waiting-on-hardware`

Only after Home Assistant is running and the sensors are paired.

- [ ] Control tablet (check the Marketplace checklist in the plan)
- [ ] Information display (e-ink, ESP32 panel or a read-only tablet)

### 21. Server day: install Proxmox and the core services

Labels: `software`, `waiting-on-hardware`

Follow `docs/server-day-checklist.md` from the top, one step at a time.

- [ ] BIOS settings
- [ ] Proxmox
- [ ] Pi-hole
- [ ] Home Assistant
- [ ] Immich
- [ ] Forgejo
- [ ] Backups and power
- [ ] Final checks

### 22. Pair the two Shelly devices

Labels: `smart-home`, `waiting-on-hardware`

- [ ] Pair the Shelly BLU H&T ZB over Zigbee
- [ ] Pair the Shelly Wave Plug US over Z-Wave, using the DSK PIN from the password manager
- [ ] Name the devices and areas with `docs/naming-scheme.md`
- [ ] Download a backup of each radio network

### 23. Switch the eero DNS to Pi-hole and test the streaming apps

Labels: `network`, `waiting-on-hardware`

- [ ] Test Pi-hole from one PC first by setting its own DNS
- [ ] Set the eero Custom DNS to Pi-hole, with a fallback, when nobody is online
- [ ] Open each streaming app on the TV and check it works
- [ ] Allowlist any blocked domain, or turn Custom DNS off to go back

### 24. Set up backups and run the restore drills

Labels: `backup`, `waiting-on-hardware`

- [ ] Schedule Proxmox backups to the external drive
- [ ] Back up photos and music to the external drive
- [ ] Restore a VM to a test VM
- [ ] Restore a few sample photos
- [ ] Run the power, eero reboot and DNS fallback drills (`docs/architecture.md`)

### 25. Download Wikipedia and maps, record checksums, make the cold copy

Labels: `media`, `backup`, `waiting-on-hardware`

Follow `docs/offline-library.md`.

- [ ] English Wikipedia with pictures, and the no-pictures version for the phone
- [ ] Maps for the United States and Canada, and the world if affordable
- [ ] Record SHA-256 checksums and commit `manifest.csv`
- [ ] Copy everything to the hard drive and store it safely
- [ ] Set reminders: refresh yearly, check the drive every 6 to 12 months

### 26. Move photos from Google Photos to Immich

Labels: `photos`, `waiting-on-hardware`

Only after the backup drive exists.

- [ ] Import a small test batch first
- [ ] Check dates, albums and video playback
- [ ] Import the rest from Google Takeout
- [ ] Confirm the photos are on the data SSD and the backup drive
- [ ] Delete from Google last

### 27. Identify the spare Ubiquiti gear and decide about phase two

Labels: `network`, `hardware`, `decision`

Found a Ubiquiti EdgeRouter X, a round access point and a PoE injector (2026-12-08). Not part of the first build.

- [ ] Read the model name on the underside of the access point
- [ ] Read the output voltage on the PoE injector and each power adapter (24 V versus 48 V), and match adapters to devices
- [ ] Check the current controller software requirements for the access point model
- [ ] Before connecting anything: factory reset and update the firmware
- [ ] Decide whether to use it later (replace the eero, VLANs, per-device Pi-hole stats)

Do not plug the wrong adapter into a device. See `docs/network-plan.md` and `docs/devices.md`.
