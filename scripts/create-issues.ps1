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
  @{ Name = 'phase-3'; Color = 'BA7517'; Description = 'Phase 3: seasonal and fun automation' }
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
)

foreach ($i in $issues) {
  gh issue create --title $i.Title --body $i.Body --label $i.Labels
}

Write-Host 'Done. Open the Issues tab on GitHub to check.'
