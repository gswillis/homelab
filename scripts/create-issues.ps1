# Creates the homelab labels and issues on GitHub.
# Run ONCE from the repo folder, after installing the GitHub CLI and running: gh auth login
# Run with: powershell -ExecutionPolicy Bypass -File .\scripts\create-issues.ps1
# Running it a second time creates duplicate issues. Labels are safe to repeat.

$ErrorActionPreference = 'Stop'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw 'Install the GitHub CLI first: winget install --id GitHub.cli -e' }
gh auth status | Out-Null

$labels = @(
  @{ Name = 'phase-1'; Color = '1D76DB'; Description = 'Phase 1: basic server functionality' }
  @{ Name = 'phase-2'; Color = '534AB7'; Description = 'Phase 2: adding functionality' }
  @{ Name = 'phase-3'; Color = 'BA7517'; Description = 'Phase 3: fun, medium goals' }
  @{ Name = 'phase-4'; Color = '993C1D'; Description = 'Phase 4: big lifts' }
  @{ Name = 'common'; Color = '6E7781'; Description = 'Applies to every phase' }
  @{ Name = 'hardware'; Color = '0E8A16'; Description = 'Buying or installing hardware' }
  @{ Name = 'network'; Color = '0075CA'; Description = 'Router, DNS and addresses' }
  @{ Name = 'docs'; Color = '5319E7'; Description = 'Documents and notes' }
  @{ Name = 'software'; Color = 'BFD4F2'; Description = 'Software setup' }
  @{ Name = 'security'; Color = 'D93F0B'; Description = 'Passwords, accounts and hardening' }
  @{ Name = 'backup'; Color = 'FBCA04'; Description = 'Backups and cold storage' }
  @{ Name = 'smart-home'; Color = 'C2E0C6'; Description = 'Home Assistant, sensors and displays' }
  @{ Name = 'media'; Color = 'F9D0C4'; Description = 'Jellyfin, music and the offline library' }
  @{ Name = 'photos'; Color = 'FEF2C0'; Description = 'Immich and the Google Photos move' }
  @{ Name = 'decision'; Color = '7057FF'; Description = 'A choice to make' }
  @{ Name = 'learning'; Color = '006B75'; Description = 'Reading and practice' }
  @{ Name = 'waiting-on-hardware'; Color = 'CCCCCC'; Description = 'Blocked until the hardware arrives' }
  @{ Name = 'moving'; Color = 'B60205'; Description = 'Depends on the move' }
)

foreach ($l in $labels) {
  gh label create $l.Name --color $l.Color --description $l.Description --force
}

$issues = @(
  @{
    Title = 'Secure the GitHub account'
    Labels = 'common,security'
    Body = @'
Turn on two-factor authentication and keep the email address private.

- [ ] Two-factor authentication is on
- [ ] Recovery codes are saved in the password manager, not in git
- [ ] Commit email uses the GitHub noreply address

See `docs/common/ssh-setup.md` and `docs/common/password-manager.md`.
'@
  }
  @{
    Title = 'Set up a password manager'
    Labels = 'common,security'
    Body = @'
Pick one and set it up before creating the first server logins.

- [ ] Choose Bitwarden, Proton Pass or KeePassXC (`docs/common/password-manager.md`)
- [ ] Make a long master passphrase and write it down once, kept somewhere physically safe
- [ ] Turn on two-factor for the vault and keep recovery codes on paper
- [ ] Import browser passwords, then delete the browser copy and the export file
- [ ] Back up the vault to the external drive once it exists
'@
  }
  @{
    Title = 'Generate an SSH key and add it to GitHub'
    Labels = 'common,security'
    Body = @'
Follow `docs/common/ssh-setup.md`.

- [ ] Make an ed25519 key with a passphrase
- [ ] Save the passphrase in the password manager
- [ ] Add the public key to GitHub
- [ ] Test with `ssh -T git@github.com`
- [ ] Switch the repo remote to SSH
'@
  }
  @{
    Title = 'Review the open decisions in the architecture doc'
    Labels = 'common,decision,docs'
    Body = @'
- [ ] Read the open decisions in `docs/common/architecture.md`
- [ ] Settle each one or accept it as open
- [ ] Walk through the failure scenarios and note the gaps you care about
'@
  }
  @{
    Title = 'Moving: do the location-free tasks now and hold the rest'
    Labels = 'common,moving,decision'
    Body = @'
You are moving soon and do not know where yet. See `docs/common/moving-plan.md`.

- [ ] Do now: password manager, GitHub two-factor, SSH key, sensor label photos, music tagging, photo cleanup, study guide
- [ ] Hold: router and subnet, ISP and modem, eero decision, server placement, mirror wall spot, Marketplace alerts, Govee sensor placement
- [ ] Before the move: back up, commit and push, record settings, download radio backups, shut down cleanly
- [ ] Packing: carry the backup drive yourself, keep adapters and sticks together
- [ ] After the move: internet first, then the server, then the sensors
- [ ] If moving outside North America, check the Z-Wave region
'@
  }
  @{
    Title = 'Sensor plan: fill in the worksheet from the new floor plan'
    Labels = 'common,smart-home,moving'
    Body = @'
See `docs/common/sensor-plan.md`.

- [ ] Get or draw a floor plan of the new place
- [ ] Fill in the worksheet room by room (the template totals about 9 temperature sensors, 8 door contacts, 5 motion sensors, 9 leak sensors and 10 plugs for a typical home)
- [ ] Mark the water leak spots first
- [ ] Subtract what you already own (one temperature sensor, one plug)
- [ ] Add the planned devices to `docs/common/devices.md`
'@
  }
  @{
    Title = 'Capacity check: RAM for the mini PC and the added services'
    Labels = 'common,hardware,decision'
    Body = @'
- [ ] Prefer a mini PC with 32 GB of RAM, or one that lets you upgrade to it
- [ ] After phase 1, check Proxmox's memory use
- [ ] Check again after each phase 2 service (`docs/phase_2/extra-services.md`)
'@
  }
  @{
    Title = 'Photograph sensor labels into the password manager'
    Labels = 'phase-1,smart-home,security'
    Body = @'
Do this before pairing anything.

- [ ] Photograph the box and label of the Shelly BLU H&T ZB
- [ ] Photograph the box and label of the Shelly Wave Plug US, including the Z-Wave DSK label with the 5-digit PIN
- [ ] Store the photos in the password manager. Never commit PINs, QR codes or DSKs to git
- [ ] Do not pair either device to anything else yet
- [ ] Remember: never use the Wave Plug with an EV charger
'@
  }
  @{
    Title = 'Record the eero model, subnet and DHCP range'
    Labels = 'phase-1,network,docs,moving'
    Body = @'
Fill in the router facts in `docs/phase_1/network-plan.md`. The subnet will probably change after the move, so redo this at the new place.

- [ ] eero model
- [ ] Home subnet (first three numbers of any device address)
- [ ] DHCP range
- [ ] Confirm the modem is modem-only, with no router or Wi-Fi of its own
'@
  }
  @{
    Title = 'Find the eero rental fee and decide about buying'
    Labels = 'phase-1,network,decision'
    Body = @'
Owning is a cost question, not a technical one.

- [ ] Find the monthly equipment fee on the bill
- [ ] Work out the break-even: purchase price divided by the monthly fee
- [ ] Decide after the server and UPS are running

See `docs/phase_1/network-plan.md`, section Rented gear.
'@
  }
  @{
    Title = 'Fill in device rooms and agree the naming scheme'
    Labels = 'phase-1,docs,smart-home'
    Body = @'
- [ ] Add the room for each device in `docs/common/devices.md`
- [ ] Review the room and device names in `docs/common/naming-scheme.md`
- [ ] Commit the changes
'@
  }
  @{
    Title = 'Plan address reservations'
    Labels = 'phase-1,network,docs,moving'
    Body = @'
Do this after the eero details are recorded, at the new place.

- [ ] Fill in the address table in `docs/phase_1/network-plan.md`
- [ ] Reserve addresses in the eero app after each device has connected once
'@
  }
  @{
    Title = 'Read the Home Assistant study guide and take the quiz'
    Labels = 'phase-1,learning'
    Body = @'
- [ ] Read `docs/phase_1/home-assistant-study-guide.md`
- [ ] Answer the six quiz questions without looking
'@
  }
  @{
    Title = 'Set up Marketplace and eBay alerts'
    Labels = 'phase-1,hardware,moving'
    Body = @'
Follow `docs/phase_1/marketplace-shopping.md`. Listings are local, so set the alerts after the move, around the new location.

- [ ] Save searches for the mini PC models on the shortlist
- [ ] Turn on notifications in Facebook and eBay
- [ ] Open the app every day or two, because Facebook alerts are not always immediate
'@
  }
  @{
    Title = 'Check the photo library size and clean up'
    Labels = 'phase-1,photos'
    Body = @'
- [ ] Check the size in Google Photos or Takeout, to confirm the 1 TB estimate
- [ ] Delete obvious junk and duplicates
- [ ] Do not start a full Takeout until the data SSD and backup drive exist
'@
  }
  @{
    Title = 'Choose the mini PC'
    Labels = 'phase-1,hardware,decision'
    Body = @'
Check each candidate against this list (`docs/phase_1/marketplace-shopping.md`, section on mini PCs).

- [ ] 16 GB RAM or more, ideally upgradable
- [ ] At least 4 USB ports, a couple of them USB 2.0 if possible (5 if you add a radio dongle for the water sensors)
- [ ] Ethernet
- [ ] Intel integrated graphics (no F suffix on desktop-class chips)
- [ ] Includes a system SSD of 500 GB or more
- [ ] A free 2.5 inch SATA bay, or a second M.2 slot
- [ ] Power adapter included
- [ ] Price fits the $1,200 ceiling together with the drives, UPS and sticks
'@
  }
  @{
    Title = 'Buy the 4 TB data SSD and the hard drive'
    Labels = 'phase-1,hardware,backup,decision'
    Body = @'
Decide against live prices. SSD prices are very high in late 2026.

- [ ] Data SSD, 4 TB: SATA is about $320 to $330, NVMe $550 to $1,000
- [ ] Hard drive, 4 TB, for backups and the cold copy: about $80 to $110
- [ ] Format any external drive as exFAT, NTFS or ext4, not FAT32

See `docs/phase_2/offline-library.md`.
'@
  }
  @{
    Title = 'Buy a UPS'
    Labels = 'phase-1,hardware'
    Body = @'
- [ ] Line-interactive, 600 to 850 VA, pure sine wave, with a USB data port
- [ ] Plug in the server, eero and modem
- [ ] Set up NUT for automatic shutdown after the server is running
'@
  }
  @{
    Title = 'Buy the Zigbee and Z-Wave sticks and extension cables'
    Labels = 'phase-1,hardware,smart-home'
    Body = @'
- [ ] Zigbee stick (Home Assistant Connect ZBT-2 or similar)
- [ ] Z-Wave stick, US version (Home Assistant Connect ZWA-2 or similar)
- [ ] Two short USB extension cables, to keep the sticks away from USB 3 ports
'@
  }
  @{
    Title = 'Server day: install Proxmox and the core services'
    Labels = 'phase-1,software,waiting-on-hardware'
    Body = @'
Follow `docs/phase_1/server-day-checklist.md` from the top, one step at a time.

- [ ] BIOS settings
- [ ] Proxmox
- [ ] Pi-hole
- [ ] Home Assistant
- [ ] Immich
- [ ] Forgejo
- [ ] Backups and power
- [ ] Final checks
'@
  }
  @{
    Title = 'Pair the two Shelly devices'
    Labels = 'phase-1,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Pair the Shelly BLU H&T ZB over Zigbee
- [ ] Pair the Shelly Wave Plug US over Z-Wave, using the DSK PIN from the password manager
- [ ] Name the devices and areas with `docs/common/naming-scheme.md`
- [ ] Download a backup of each radio network
'@
  }
  @{
    Title = 'Switch the eero DNS to Pi-hole and test the streaming apps'
    Labels = 'phase-1,network,waiting-on-hardware'
    Body = @'
- [ ] Test Pi-hole from one PC first by setting its own DNS
- [ ] Set the eero Custom DNS to Pi-hole, with a fallback, when nobody is online
- [ ] Open each streaming app on the TV and check it works
- [ ] Allowlist any blocked domain, or turn Custom DNS off to go back
'@
  }
  @{
    Title = 'Set up backups and run the restore drills'
    Labels = 'phase-1,backup,waiting-on-hardware'
    Body = @'
- [ ] Schedule Proxmox backups to the external drive
- [ ] Back up photos to the external drive
- [ ] Restore a VM to a test VM
- [ ] Restore a few sample photos
- [ ] Run the power, eero reboot and DNS fallback drills (`docs/common/architecture.md`)
'@
  }
  @{
    Title = 'Move photos from Google Photos to Immich'
    Labels = 'phase-1,photos,waiting-on-hardware'
    Body = @'
Only after the backup drive exists.

- [ ] Import a small test batch first
- [ ] Check dates, albums and video playback
- [ ] Import the rest from Google Takeout
- [ ] Confirm the photos are on the data SSD and the backup drive
- [ ] Delete from Google last
'@
  }
  @{
    Title = 'Operations: set up uptime monitoring'
    Labels = 'phase-1,software,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 1.

- [ ] Create the `uptimekuma` container
- [ ] Add checks for Pi-hole, Home Assistant, Immich, Proxmox and the internet
- [ ] Send alerts through the plan from the alert routing issue
'@
  }
  @{
    Title = 'Operations: decide and test alert routing'
    Labels = 'phase-1,software,decision'
    Body = @'
See `docs/phase_1/operations.md`, section 2.

- [ ] Choose paths for each alert type (Home Assistant app, email, ntfy)
- [ ] Use two paths for the important ones
- [ ] Send a test alert down every path
'@
  }
  @{
    Title = 'Operations: hardening baseline'
    Labels = 'phase-1,security,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 3.

- [ ] Two-factor on the Proxmox web page
- [ ] SSH keys, with password login off
- [ ] A non-root admin user
- [ ] Proxmox firewall, with a snapshot first
- [ ] Automatic security updates for the guests
'@
  }
  @{
    Title = 'Operations: drive, temperature and UPS health alerts'
    Labels = 'phase-1,backup,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 4.

- [ ] SMART health alerts for the SSDs and the hard drive
- [ ] Temperature thresholds
- [ ] UPS events from NUT sent to the alert paths
'@
  }
  @{
    Title = 'Operations: backup retention, verification and the recovery kit'
    Labels = 'phase-1,backup,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 5.

- [ ] Scheduled backups with a retention rule
- [ ] Verification and failure alerts
- [ ] A quarterly restore test on the calendar
- [ ] A printed recovery sheet, an installer USB stick and a copy of the repo on the backup drive
- [ ] Tell one trusted person where the kit is
'@
  }
  @{
    Title = 'Operations: export configs to git'
    Labels = 'phase-1,software,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 6.

- [ ] A script that exports only non-secret configs
- [ ] Review the diff for secrets before the first commit
- [ ] Schedule it nightly
'@
  }
  @{
    Title = 'Operations: file share and PC backup'
    Labels = 'phase-1,software,backup,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 7.

- [ ] Create the `fileshare` container and a share
- [ ] Map it on the PC
- [ ] Turn on automatic PC backups and restore a test file
'@
  }
  @{
    Title = 'Operations: local DNS names and the household start page'
    Labels = 'phase-1,software,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 8.

- [ ] Add a local DNS entry for each service under `home.arpa`
- [ ] Create the start page and set it as the household browser home page
- [ ] Update the household guide with the start page address
'@
  }
  @{
    Title = 'Home Assistant basics pack'
    Labels = 'phase-1,smart-home,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 9.

- [ ] Presence detection with the app on each phone
- [ ] Low-battery alerts for every battery sensor
- [ ] An energy dashboard from the Wave Plug's metering
- [ ] A leaving scene and a goodnight scene
'@
  }
  @{
    Title = 'Choose the Zigbee channel before pairing'
    Labels = 'phase-1,smart-home,network'
    Body = @'
See `docs/phase_2/network-performance.md`.

- [ ] Check which Wi-Fi channels your eero and your neighbors use on 2.4 GHz
- [ ] Choose Zigbee channel 15, 20 or 25 (Home Assistant's guidance)
- [ ] Set it before pairing any Zigbee device, because changing it later means re-pairing
- [ ] Keep the Zigbee stick on an extension cable, away from USB 3 ports
'@
  }
  @{
    Title = 'Immich family setup'
    Labels = 'phase-1,photos,waiting-on-hardware'
    Body = @'
See `docs/phase_1/operations.md`, section 10.

- [ ] An account for each person
- [ ] Partner sharing and shared albums where wanted
- [ ] Wi-Fi-only upload on each phone
- [ ] Agree a deletion rule first
- [ ] Write the Takeout import steps, and import only after the backup drive exists
'@
  }
  @{
    Title = 'Network baseline: measure wired and Wi-Fi speeds'
    Labels = 'phase-1,network,moving'
    Body = @'
Do this after the move and the server day. See `docs/phase_2/network-performance.md`.

- [ ] Wired speed test from the PC at the router
- [ ] `iperf3` between the PC and the server
- [ ] Wi-Fi speed tests in several rooms
- [ ] Record the results in the table
'@
  }
  @{
    Title = 'Check the music: size, formats, tags and folders'
    Labels = 'phase-2,media'
    Body = @'
About 150 GB of music is the starting Jellyfin library.

- [ ] Confirm the size and the mix of MP3 and FLAC
- [ ] Check and fix tags and cover art (MusicBrainz Picard is a free tagger)
- [ ] Arrange folders as `Artist / Album / 01 - Track`

See `docs/phase_2/media-library.md`.
'@
  }
  @{
    Title = 'Find the Samsung TV model year and check for the Jellyfin app'
    Labels = 'phase-2,media'
    Body = @'
- [ ] Find the model code (Settings, Support, About This TV) and confirm the year
- [ ] Search the TV app store for Jellyfin
- [ ] If the TV is 2020 or older, choose between sideloading and a streaming device

See `docs/phase_2/media-library.md`.
'@
  }
  @{
    Title = 'Check the internet plan for data caps'
    Labels = 'phase-2,network,media'
    Body = @'
Large downloads are coming: English Wikipedia is about 127 GB, plus maps.

- [ ] Check whether the plan has a monthly cap
- [ ] If it does, plan the downloads across months
'@
  }
  @{
    Title = 'Set up Jellyfin with the music library'
    Labels = 'phase-2,media,waiting-on-hardware'
    Body = @'
Follow the Jellyfin section of `docs/phase_2/phase-2-checklist.md`.

- [ ] Create the `jellyfin` container or VM with a fixed address
- [ ] Copy a small batch of music and test playback
- [ ] Keep automatic port mapping (UPnP) off
- [ ] Include the Jellyfin VM and the music in the backups
'@
  }
  @{
    Title = 'Download Wikipedia and maps, record checksums, make the cold copy'
    Labels = 'phase-2,media,backup,waiting-on-hardware'
    Body = @'
Follow `docs/phase_2/offline-library.md`.

- [ ] English Wikipedia with pictures, and the no-pictures version for the phone
- [ ] Maps for the United States and Canada, and the world if affordable
- [ ] Record SHA-256 checksums and commit `manifest.csv`
- [ ] Copy everything to the hard drive and store it safely
- [ ] Set reminders: refresh yearly, check the drive every 6 to 12 months
'@
  }
  @{
    Title = 'Water sensors: identify the Govee models you own or plan to buy'
    Labels = 'phase-2,smart-home,decision'
    Body = @'
Reserved space. See `docs/phase_2/water-sensors.md`.

- [ ] Write down the sensor model numbers (for example H5054 or H5058)
- [ ] Write down the gateway model (for example H5040 or H5043)
- [ ] Record them in `docs/common/devices.md`
- [ ] Decide how many sensors and where they will go
'@
  }
  @{
    Title = 'Water sensors: choose the Home Assistant route'
    Labels = 'phase-2,smart-home,decision'
    Body = @'
Options in `docs/phase_2/water-sensors.md`.

- [ ] A: community cloud integration (easiest, uses Govee's cloud)
- [ ] B: local rtl_433 radio dongle with MQTT (local, more setup, 433 MHz models)
- [ ] C: official Govee Bluetooth integration (check the supported list)
- [ ] D: Zigbee or Z-Wave leak sensors instead (fully local)
- [ ] Verify the route against the current documentation for your exact model before buying
'@
  }
  @{
    Title = 'Water sensors: place, test and set up layered alerts'
    Labels = 'phase-2,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Place sensors by the water heater, washer, dishwasher, sinks and lowest point of the basement
- [ ] Test each with a wet finger
- [ ] Keep the gateway's own alerts as one layer
- [ ] Add a Home Assistant automation as a second layer
- [ ] Add a local audible alarm
- [ ] Reserve an address for the gateway
- [ ] Record the battery type and replacement date
'@
  }
  @{
    Title = 'Buy the displays last'
    Labels = 'phase-2,hardware,smart-home,waiting-on-hardware'
    Body = @'
Only after Home Assistant is running and the sensors are paired.

- [ ] Control tablet (check the Marketplace checklist in the plan)
- [ ] Information display (e-ink, ESP32 panel or a read-only tablet)
'@
  }
  @{
    Title = 'Identify the spare Ubiquiti gear and decide about phase 2'
    Labels = 'phase-2,network,hardware,decision'
    Body = @'
Found a Ubiquiti EdgeRouter X, a round access point and a PoE injector (2026-12-08). Not part of the first build.

- [ ] Read the model name on the underside of the access point
- [ ] Read the output voltage on the PoE injector and each power adapter (24 V versus 48 V), and match adapters to devices
- [ ] Check the current controller software requirements for the access point model
- [ ] Before connecting anything: factory reset and update the firmware
- [ ] Decide whether to use it later (replace the eero, VLANs, per-device Pi-hole stats)

Do not plug the wrong adapter into a device. See `docs/phase_1/network-plan.md` and `docs/common/devices.md`.
'@
  }
  @{
    Title = 'Smart mirror: decide the wall spot, size and orientation'
    Labels = 'phase-2,decision,smart-home,moving'
    Body = @'
- [ ] Pick the spot and measure width, height and depth (after the move)
- [ ] Choose portrait or landscape (probably portrait)
- [ ] Confirm a power outlet and a route for a network cable

See `docs/phase_2/smart-mirror.md`.
'@
  }
  @{
    Title = 'Smart mirror: reuse or buy the display'
    Labels = 'phase-2,hardware,smart-home'
    Body = @'
- [ ] Check for a spare monitor or TV
- [ ] Check brightness in the spec sheet (300 nits or more)
- [ ] Check for dead pixels and an HDMI input

See `docs/phase_2/smart-mirror-shopping-list.md`.
'@
  }
  @{
    Title = 'Smart mirror: buy the mirror material'
    Labels = 'phase-2,hardware,smart-home'
    Body = @'
- [ ] Choose film, acrylic, glass or glass smart mirror
- [ ] Order to the visible screen area plus 2 cm on each side
- [ ] Do not join two pieces
- [ ] If using a thrift store frame, remember a regular mirror is opaque, so replace the glass
'@
  }
  @{
    Title = 'Smart mirror: buy the Raspberry Pi kit'
    Labels = 'phase-2,hardware,smart-home'
    Body = @'
- [ ] Raspberry Pi 5 (1 GB) at about $45, or Pi 4 (2 GB) at about $67.50
- [ ] Official power supply
- [ ] 32 GB or larger microSD card
- [ ] Case with heat sink
- [ ] micro-HDMI to HDMI cable
- [ ] Ethernet cable

Check current prices, because Pi prices have risen in 2026.
'@
  }
  @{
    Title = 'Smart mirror: buy the frame, backing and mounting hardware'
    Labels = 'phase-2,hardware,smart-home'
    Body = @'
- [ ] Frame deep enough for the display and airflow
- [ ] Matte black backing
- [ ] Spacers or foam tape
- [ ] Heavy-duty wall anchors rated well above the weight, and a French cleat or brackets
- [ ] Cable cover or clips
'@
  }
  @{
    Title = 'Smart mirror: deploy the MagicMirror container'
    Labels = 'phase-2,software,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Create the `magicmirror` container with a fixed address
- [ ] Check the page from a PC on the home network
- [ ] Commit a `config.example.js` to git, with no secrets
'@
  }
  @{
    Title = 'Smart mirror: set up the web data'
    Labels = 'phase-2,software,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Private calendar link (iCal). Keep it secret
- [ ] Weather module, and an API key if the provider needs one
- [ ] A few news feeds
- [ ] Store the link and keys in the password manager, never in git
'@
  }
  @{
    Title = 'Smart mirror: kiosk browser, screen schedule and tests'
    Labels = 'phase-2,software,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Pi starts a fullscreen browser pointed at the server page at boot
- [ ] Screen turns off at night
- [ ] Test the server-off case
- [ ] Test the internet-down case
- [ ] Mount and tidy the cables
'@
  }
  @{
    Title = 'Remote access with Tailscale (optional)'
    Labels = 'phase-2,security,decision'
    Body = @'
Only after the system has run at home for a few weeks. See the remote access section of `docs/phase_2/phase-2-checklist.md`.

- [ ] Decide what you want to reach while away (Home Assistant, photos, music)
- [ ] Create a Tailscale account with two-factor
- [ ] Keep every router port closed
- [ ] Update the security notes and `docs/common/architecture.md` (D8)
'@
  }
  @{
    Title = 'Extra services: Paperless-ngx document archive'
    Labels = 'phase-2,software,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 1.

- [ ] Create the `paperless` container and the consume, media and export folders
- [ ] Connect a scanner or a phone scanning app
- [ ] Run a test scan
- [ ] Add the exporter to the backups
'@
  }
  @{
    Title = 'Extra services: energy monitoring'
    Labels = 'phase-2,hardware,smart-home,decision,moving'
    Body = @'
See `docs/phase_2/extra-services.md`, section 2. After the move.

- [ ] Look at the new panel and choose a monitor (Shelly EM has a local integration, check Emporia's local or cloud behavior)
- [ ] Hire an electrician. Do not do panel work yourself
- [ ] Add it to Home Assistant's energy dashboard
'@
  }
  @{
    Title = 'Extra services: home safety alerts'
    Labels = 'phase-2,smart-home,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 3.

- [ ] Freeze alerts for the basement and garage
- [ ] Door-open and garage-open alerts
- [ ] Decide whether to add reporting alarms (never replace certified alarms)
'@
  }
  @{
    Title = 'Extra services: local HTTPS names with a reverse proxy'
    Labels = 'phase-2,software,decision,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 4. Late, after the basics are stable.

- [ ] Decide whether to buy a domain (a small yearly cost)
- [ ] Set up the `proxy` container and DNS-based certificates
- [ ] Move services behind it one at a time
'@
  }
  @{
    Title = 'Extra services: audiobooks, ebooks and podcasts'
    Labels = 'phase-2,media,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 5.

- [ ] Create the `audiobookshelf` container, and Kavita or Calibre-Web if wanted
- [ ] Add DRM-free files and test on the phone
- [ ] Add the folders to the backups
'@
  }
  @{
    Title = 'Extra services: household apps (recipes, shopping list, inventory)'
    Labels = 'phase-2,software,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 6.

- [ ] Create the `mealie` and `homebox` containers
- [ ] Enter the inventory room by room, with serial numbers and receipts
- [ ] Add them to the backups
'@
  }
  @{
    Title = 'Extra services: household wiki'
    Labels = 'phase-2,software,docs,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 7.

- [ ] Create the `wiki` container
- [ ] Move the household guide in and add emergency steps
- [ ] Decide the master copy of the guide
'@
  }
  @{
    Title = 'Extra services: private calendar and contacts'
    Labels = 'phase-2,software,decision,waiting-on-hardware'
    Body = @'
See `docs/phase_2/extra-services.md`, section 8. Works best after remote access.

- [ ] Add Tailscale first, if you want away-from-home sync
- [ ] Create the `radicale` container and a sync app on each phone
- [ ] Import the data, and keep Google as a backup until it is proven
'@
  }
  @{
    Title = 'Network performance: tune placement, backhaul, cabling and channels'
    Labels = 'phase-2,network'
    Body = @'
See `docs/phase_2/network-performance.md`.

- [ ] Fix the worst bottleneck from the baseline first
- [ ] Try router or node positions, and wired backhaul for extra nodes
- [ ] Replace any cable that links at 100 Mbps
- [ ] Set 2.4 GHz Wi-Fi to 20 MHz if the app allows
'@
  }
  @{
    Title = 'Network performance: iperf3 and optional Speedtest Tracker'
    Labels = 'phase-2,network,software,waiting-on-hardware'
    Body = @'
See `docs/phase_2/network-performance.md`.

- [ ] Create the `iperf3` container
- [ ] Optionally add a Speedtest Tracker to log internet tests
- [ ] Re-test every quarter and after any change
'@
  }
  @{
    Title = 'Tree: check the tree''s lights and controller'
    Labels = 'phase-3,smart-home,decision'
    Body = @'
See `docs/phase_3/christmas-tree.md`.

- [ ] Add up the watts on the light strings or the tree's label
- [ ] Check whether a pre-lit tree's controller comes back on by itself when power returns
- [ ] Check that the cords and plugs are in good condition and indoor rated
'@
  }
  @{
    Title = 'Tree: choose smart plug, WLED or ready-made smart lights'
    Labels = 'phase-3,smart-home,decision'
    Body = @'
Options in `docs/phase_3/christmas-tree.md`.

- [ ] A: smart plug (recommended start)
- [ ] B: WLED lights (colors, effects, more work)
- [ ] C: ready-made smart lights (check Home Assistant support and any cloud dependency)
'@
  }
  @{
    Title = 'Tree: buy or reuse a smart plug'
    Labels = 'phase-3,hardware,smart-home'
    Body = @'
- [ ] Decide whether to reuse the Shelly Wave Plug US or buy another Z-Wave or Zigbee plug
- [ ] Prefer a plug with power metering
- [ ] Check the plug rating against the tree's total watts
'@
  }
  @{
    Title = 'Tree: set up the on-at-dusk and off-at-bedtime automations'
    Labels = 'phase-3,smart-home,waiting-on-hardware'
    Body = @'
After phase 1 works.

- [ ] Pair the plug and name it with the naming scheme
- [ ] Add the two automations (examples in `docs/phase_3/christmas-tree.md`)
- [ ] Add a dashboard card
- [ ] Test the off-time automation
'@
  }
  @{
    Title = 'Tree: basic outlet timer for this season (optional)'
    Labels = 'phase-3,hardware'
    Body = @'
This season, before the server exists.

- [ ] Buy a basic outlet timer
- [ ] Set dusk and bedtime times
- [ ] Keep watering a real tree daily
'@
  }
  @{
    Title = 'Exterior lights: list the strings, watts and zones'
    Labels = 'phase-3,smart-home'
    Body = @'
See `docs/phase_3/exterior-lights.md`.

- [ ] List each string and its watts
- [ ] Group them into zones (porch, roofline, trees, walkway)
- [ ] Check the total watts per zone
'@
  }
  @{
    Title = 'Exterior lights: check the outlets and the winter low'
    Labels = 'phase-3,hardware,moving'
    Body = @'
Do this after the move.

- [ ] Outlets are GFCI protected and have in-use covers
- [ ] Check what else shares each outlet's circuit
- [ ] Compare the winter low temperature with each plug's rated range (the Zooz outdoor plugs list 32 to 104 degrees F)
'@
  }
  @{
    Title = 'Exterior lights: choose the plug type'
    Labels = 'phase-3,hardware,decision,moving'
    Body = @'
Options in `docs/phase_3/exterior-lights.md`.

- [ ] A: outdoor Z-Wave plug (local, 32 degrees F minimum for the Zooz plugs)
- [ ] B: outdoor Wi-Fi plug with a wide range, such as the Leviton Matter plug (-20 degrees F)
- [ ] C: Lutron Caseta outdoor plug with its bridge
- [ ] D: in-wall switch controlling an exterior outlet (electrician)
- [ ] E: protected plug in a garage feeding an outdoor cord
- [ ] Do not use the Wave Plug US outdoors
'@
  }
  @{
    Title = 'Exterior lights: pair the plugs and add the holiday mode automations'
    Labels = 'phase-3,smart-home,waiting-on-hardware'
    Body = @'
After phase 1 works.

- [ ] Pair and name the plugs
- [ ] Create a holiday mode helper
- [ ] Add on-at-dusk and off-at-night automations (examples in `docs/phase_3/exterior-lights.md`)
- [ ] Test the power-outage behavior and the off-time automation
'@
  }
  @{
    Title = 'Info dashboard: list your interests and parameters'
    Labels = 'phase-3,smart-home'
    Body = @'
See `docs/phase_3/info-dashboard.md`.

- [ ] Teams, leagues, news topics, outlets and keywords
- [ ] Refresh rules (slow normally, fast during games) and quiet hours
- [ ] A profile for each person if wanted
'@
  }
  @{
    Title = 'Info dashboard: set up the data sources'
    Labels = 'phase-3,software,waiting-on-hardware'
    Body = @'
- [ ] Install the TeamTracker integration through HACS and add the teams (it uses ESPN's unofficial endpoints, so expect occasional breakage)
- [ ] Create the `freshrss` container and add the feeds and keyword filters
- [ ] Keep any API keys in the password manager, not git
'@
  }
  @{
    Title = 'Info dashboard: choose the display and build the layout'
    Labels = 'phase-3,smart-home,decision'
    Body = @'
- [ ] Choose the smart mirror, the information display or a tablet
- [ ] Build the layout with a few items first
- [ ] Add game day mode and test what happens if a source fails
'@
  }
  @{
    Title = 'Garden sensors: list the plants and zones'
    Labels = 'phase-3,smart-home,moving'
    Body = @'
See `docs/phase_3/garden-sensors.md`. After the move.

- [ ] List indoor plants and pots
- [ ] List outdoor pots, beds and garden zones
- [ ] Count sensors (one per plant type or watering zone)
'@
  }
  @{
    Title = 'Garden sensors: choose the sensor type'
    Labels = 'phase-3,hardware,decision'
    Body = @'
- [ ] A: Zigbee soil sensors (local, few outdoor-rated)
- [ ] B: Ecowitt WH51 or WH52 with a gateway (proven outdoors, needs the gateway and the right frequency for your region)
- [ ] C: Xiaomi Mi Flora over Bluetooth (mediocre battery life)
- [ ] D: ESPHome DIY or Apollo PLT-1
- [ ] Check the outdoor ingress rating and the battery's temperature range
'@
  }
  @{
    Title = 'Garden sensors: buy a few, calibrate and place them'
    Labels = 'phase-3,hardware,smart-home,waiting-on-hardware'
    Body = @'
- [ ] Buy a few first and test before buying many
- [ ] Record dry and wet readings and calibrate each sensor
- [ ] Use one brand per area
- [ ] Protect or remove outdoor sensors before hard freezes
'@
  }
  @{
    Title = 'Garden sensors: alerts, dashboard and optional watering'
    Labels = 'phase-3,smart-home,waiting-on-hardware'
    Body = @'
- [ ] A dashboard with every plant's moisture
- [ ] A dry alert that waits for the reading to stay low, and a daily summary
- [ ] Low-battery alerts
- [ ] Optional automatic watering, with a maximum run time and a leak or flow failsafe
'@
  }
  @{
    Title = 'Fun: lighting scenes and routines'
    Labels = 'phase-3,smart-home'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 1.

- [ ] Pick bulbs or switches per room
- [ ] Create the scenes, the sunrise routine and the night path lights
- [ ] Tell the household how the switches should be left
'@
  }
  @{
    Title = 'Fun: appliance cycle alerts'
    Labels = 'phase-3,smart-home'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 2.

- [ ] Check each appliance's label (volts and amps)
- [ ] Choose a plug, a clamp-on monitor or a vibration sensor per appliance
- [ ] Set the done rule and route the alert
'@
  }
  @{
    Title = 'Fun: movie night scene'
    Labels = 'phase-3,smart-home'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 3.

- [ ] Check the Samsung TV integration for your model
- [ ] Build the scene and a dashboard button
'@
  }
  @{
    Title = 'Fun: family photo frame from Immich'
    Labels = 'phase-3,photos,hardware'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 4.

- [ ] Create a dedicated limited Immich user and album
- [ ] Choose ImmichFrame or Immich Kiosk and check the Immich version
- [ ] Set up the Pi or tablet and display
'@
  }
  @{
    Title = 'Fun: multi-room music with Music Assistant'
    Labels = 'phase-3,media,smart-home'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 5.

- [ ] List the speakers and their protocols
- [ ] Install Music Assistant, add Spotify and your own music
- [ ] Group the speakers and test
'@
  }
  @{
    Title = 'Fun: climate comfort automations'
    Labels = 'phase-3,smart-home,moving'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 6. After the move.

- [ ] Identify the HVAC equipment
- [ ] Add the fan and window-open automations
'@
  }
  @{
    Title = 'Fun: air quality and weather station'
    Labels = 'phase-3,smart-home,hardware'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 7.

- [ ] Choose sensors and a gateway, and check whether they are local
- [ ] Place them and add the dashboard
'@
  }
  @{
    Title = 'Fun: guest mode'
    Labels = 'phase-3,network,smart-home'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 8.

- [ ] Build the guest Wi-Fi QR card and the visitors scene
'@
  }
  @{
    Title = 'Fun: window coverings'
    Labels = 'phase-3,hardware,smart-home,moving'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 9. After the move.

- [ ] Measure the windows and check whether you may modify them
- [ ] Start with one window
'@
  }
  @{
    Title = 'Fun: local game server'
    Labels = 'phase-3,software'
    Body = @'
See `docs/phase_3/fun-projects.md`, project 10.

- [ ] Check spare capacity in Proxmox
- [ ] Create the `minecraft` container with a memory limit and back up the world
'@
  }
  @{
    Title = 'Now playing: choose the sources and the history option'
    Labels = 'phase-3,software,decision'
    Body = @'
See `docs/phase_3/now-playing-display.md`.

- [ ] Choose the sources (Spotify, Jellyfin, Music Assistant, vinyl)
- [ ] Choose the history option (local, or Last.fm)
- [ ] Decide what "private mode" hides
'@
  }
  @{
    Title = 'Now playing: build the service and the vibe rules'
    Labels = 'phase-3,software,waiting-on-hardware'
    Body = @'
- [ ] Build the `nowplaying` container and its web page
- [ ] Keep the last ten songs
- [ ] Write the tag-based vibe rules, and test with a few days of history
- [ ] Ignore plays shorter than 30 seconds
'@
  }
  @{
    Title = 'Now playing: choose and mount the display'
    Labels = 'phase-3,hardware,smart-home'
    Body = @'
- [ ] Choose a Pi with a small screen, a tablet, e-ink or an ESP32 display
- [ ] Pick the spot outside the office, with power and a network
- [ ] Test the idle state and a source failure
'@
  }
  @{
    Title = 'Vinyl: check the record player and choose the recognition option'
    Labels = 'phase-3,hardware,decision'
    Body = @'
See `docs/phase_3/vinyl-recognition.md`.

- [ ] Record the model, and whether it has a built-in phono preamp
- [ ] Choose: Vinyl Listener (automatic), Spindle, a Music Assistant provider, or album first
- [ ] Plan NFC tags on sleeves as a fallback
'@
  }
  @{
    Title = 'Vinyl: hardware, setup and tests'
    Labels = 'phase-3,hardware,waiting-on-hardware'
    Body = @'
- [ ] Buy a USB audio adapter and an RCA Y-splitter, if using a line feed
- [ ] Set up the recognizer and publish to Home Assistant over MQTT
- [ ] Test several records, and note misses
- [ ] Connect the result to the now playing display
'@
  }
  @{
    Title = 'Big lift 1: offsite backup and redundancy'
    Labels = 'phase-4,backup'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 1. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Research second machine options and cloud costs
- [ ] Decide what goes offsite
- [ ] Test a restore from each copy
'@
  }
  @{
    Title = 'Big lift 2: local camera recording (Frigate)'
    Labels = 'phase-4,hardware,smart-home'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 2. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Decide camera count and privacy rules
- [ ] Plan storage on its own drive
- [ ] Depends on structured wiring
'@
  }
  @{
    Title = 'Big lift 3: smart EV charging and energy management'
    Labels = 'phase-4,hardware,moving'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 3. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Choose the charger and the single scheduler
- [ ] Panel capacity check and an electrician
- [ ] Never use a smart plug on an EV charger
'@
  }
  @{
    Title = 'Big lift 4: network rebuild'
    Labels = 'phase-4,network'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 4. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Plan VLANs and write a rollback plan
- [ ] Use the spare Ubiquiti gear as a start, after the move
'@
  }
  @{
    Title = 'Big lift 5: structured wiring'
    Labels = 'phase-4,hardware,moving'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 5. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Plan runs and the cabinet, and check permission if you rent
- [ ] Label every cable and test each run
'@
  }
  @{
    Title = 'Big lift 6: entry and access'
    Labels = 'phase-4,hardware,security'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 6. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Choose a local-control lock and doorbell
- [ ] Keep a physical key and a battery plan
'@
  }
  @{
    Title = 'Big lift 7: local voice assistant'
    Labels = 'phase-4,software,smart-home'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 7. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Check the current speaker and server requirements
- [ ] Start with one room
'@
  }
  @{
    Title = 'Big lift 8: power resilience'
    Labels = 'phase-4,hardware'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 8. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Calculate runtime for your load
- [ ] An electrician and a transfer switch for any generator
'@
  }
  @{
    Title = 'Big lift 9: NAS and storage expansion'
    Labels = 'phase-4,hardware,backup'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 9. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Only if data outgrows the data SSD
- [ ] Plan the migration and a drive failure drill
'@
  }
  @{
    Title = 'Big lift 10: local AI services'
    Labels = 'phase-4,software,decision'
    Body = @'
See `docs/phase_4/big-lifts.md`, lift 10. Stages: research, decision, budget, prepare, install, test, document.

- [ ] Decide whether it is worth dedicated hardware
'@
  }
)

foreach ($i in $issues) {
  gh issue create --title $i.Title --body $i.Body --label $i.Labels
}

Write-Host 'Done. Open the Issues tab on GitHub to check.'
