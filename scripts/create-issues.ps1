# Creates the homelab labels and issues on GitHub.
# Run ONCE from the repo folder, after installing the GitHub CLI and running: gh auth login
# Run with: powershell -ExecutionPolicy Bypass -File .\scripts\create-issues.ps1
# Running it a second time creates duplicate issues. Labels are safe to repeat.

$ErrorActionPreference = 'Stop'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) { throw 'Install the GitHub CLI first: winget install --id GitHub.cli -e' }
gh auth status | Out-Null

$labels = @(
  @{ Name = 'hardware'; Color = '0E8A16'; Description = 'Buying or installing hardware' }
  @{ Name = 'network'; Color = '1D76DB'; Description = 'Router, DNS and addresses' }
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
)

foreach ($l in $labels) {
  gh label create $l.Name --color $l.Color --description $l.Description --force
}

$issues = @(
  @{
    Title = 'Secure the GitHub account'
    Labels = 'security'
    Body = @'
Turn on two-factor authentication and keep the email address private.

- [ ] Two-factor authentication is on
- [ ] Recovery codes are saved in the password manager, not in git
- [ ] Commit email uses the GitHub noreply address

See `docs/ssh-setup.md` and `docs/password-manager.md`.
'@
  }
  @{
    Title = 'Set up a password manager'
    Labels = 'security'
    Body = @'
Pick one and set it up before creating the first server logins.

- [ ] Choose Bitwarden, Proton Pass or KeePassXC (`docs/password-manager.md`)
- [ ] Make a long master passphrase and write it down once, kept somewhere physically safe
- [ ] Turn on two-factor for the vault and keep recovery codes on paper
- [ ] Import browser passwords, then delete the browser copy and the export file
- [ ] Back up the vault to the external drive once it exists
'@
  }
  @{
    Title = 'Photograph sensor labels into the password manager'
    Labels = 'smart-home,security'
    Body = @'
Do this before pairing anything.

- [ ] Photograph the box and label of the Shelly BLU H&T ZB
- [ ] Photograph the box and label of the Shelly Wave Plug US, including the Z-Wave DSK label with the 5-digit PIN
- [ ] Store the photos in the password manager. Never commit PINs, QR codes or DSKs to git
- [ ] Do not pair either device to anything else yet
- [ ] Remember: never use the Wave Plug with an EV charger (`docs/devices.md`)
'@
  }
  @{
    Title = 'Record the eero model, subnet and DHCP range'
    Labels = 'network,docs'
    Body = @'
Fill in the router facts in `docs/network-plan.md`.

- [ ] eero model
- [ ] Home subnet (first three numbers of any device address)
- [ ] DHCP range
- [ ] Confirm the modem is modem-only, with no router or Wi-Fi of its own
'@
  }
  @{
    Title = 'Find the eero rental fee and decide about buying'
    Labels = 'network,decision'
    Body = @'
Owning is a cost question, not a technical one.

- [ ] Find the monthly equipment fee on the bill
- [ ] Work out the break-even: purchase price divided by the monthly fee
- [ ] Decide after the server and UPS are running

See `docs/network-plan.md`, section Rented gear.
'@
  }
  @{
    Title = 'Fill in device rooms and agree the naming scheme'
    Labels = 'docs,smart-home'
    Body = @'
- [ ] Add the room for each device in `docs/devices.md`
- [ ] Review the room and device names in `docs/naming-scheme.md`
- [ ] Commit the changes
'@
  }
  @{
    Title = 'Plan address reservations'
    Labels = 'network,docs'
    Body = @'
Do this after the eero details are recorded.

- [ ] Fill in the address table in `docs/network-plan.md`
- [ ] Reserve addresses in the eero app after each device has connected once
'@
  }
  @{
    Title = 'Find the Samsung TV model year and check for the Jellyfin app'
    Labels = 'media'
    Body = @'
- [ ] Find the model code (Settings, Support, About This TV) and confirm the year
- [ ] Search the TV app store for Jellyfin
- [ ] If the TV is 2020 or older, choose between sideloading and a streaming device

See `docs/media-library.md`.
'@
  }
  @{
    Title = 'Read the Home Assistant study guide and take the quiz'
    Labels = 'learning'
    Body = @'
- [ ] Read `docs/home-assistant-study-guide.md`
- [ ] Answer the six quiz questions without looking
'@
  }
  @{
    Title = 'Generate an SSH key and add it to GitHub'
    Labels = 'security'
    Body = @'
Follow `docs/ssh-setup.md`.

- [ ] Make an ed25519 key with a passphrase
- [ ] Save the passphrase in the password manager
- [ ] Add the public key to GitHub
- [ ] Test with `ssh -T git@github.com`
- [ ] Switch the repo remote to SSH
'@
  }
  @{
    Title = 'Set up Marketplace and eBay alerts'
    Labels = 'hardware'
    Body = @'
Follow `docs/marketplace-shopping.md`.

- [ ] Save searches for the mini PC models on the shortlist
- [ ] Turn on notifications in Facebook and eBay
- [ ] Open the app every day or two, because Facebook alerts are not always immediate
'@
  }
  @{
    Title = 'Check the photo library size and clean up'
    Labels = 'photos'
    Body = @'
- [ ] Check the size in Google Photos or Takeout, to confirm the 1 TB estimate
- [ ] Delete obvious junk and duplicates
- [ ] Do not start a full Takeout until the data SSD and backup drive exist
'@
  }
  @{
    Title = 'Check the music: size, formats, tags and folders'
    Labels = 'media'
    Body = @'
About 150 GB of music is the starting Jellyfin library.

- [ ] Confirm the size and the mix of MP3 and FLAC
- [ ] Check and fix tags and cover art (MusicBrainz Picard is a free tagger)
- [ ] Arrange folders as `Artist / Album / 01 - Track`

See `docs/media-library.md`.
'@
  }
  @{
    Title = 'Check the internet plan for data caps'
    Labels = 'network,media'
    Body = @'
Large downloads are coming: English Wikipedia is about 127 GB, plus maps.

- [ ] Check whether the plan has a monthly cap
- [ ] If it does, plan the downloads across months
'@
  }
  @{
    Title = 'Review the open decisions in the architecture doc'
    Labels = 'decision,docs'
    Body = @'
- [ ] Read the open decisions in `docs/architecture.md`
- [ ] Settle each one or accept it as open
- [ ] Walk through the failure scenarios and note the gaps you care about
'@
  }
  @{
    Title = 'Choose the mini PC'
    Labels = 'hardware,decision'
    Body = @'
Check each candidate against this list (`docs/marketplace-shopping.md`, section on mini PCs).

- [ ] 16 GB RAM or more, ideally upgradable
- [ ] At least 4 USB ports, a couple of them USB 2.0 if possible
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
    Labels = 'hardware,backup,decision'
    Body = @'
Decide against live prices. SSD prices are very high in late 2026.

- [ ] Data SSD, 4 TB: SATA is about $320 to $330, NVMe $550 to $1,000
- [ ] Hard drive, 4 TB, for backups and the cold copy: about $80 to $110
- [ ] Format any external drive as exFAT, NTFS or ext4, not FAT32

See `docs/offline-library.md`.
'@
  }
  @{
    Title = 'Buy a UPS'
    Labels = 'hardware'
    Body = @'
- [ ] Line-interactive, 600 to 850 VA, pure sine wave, with a USB data port
- [ ] Plug in the server, eero and modem
- [ ] Set up NUT for automatic shutdown after the server is running
'@
  }
  @{
    Title = 'Buy the Zigbee and Z-Wave sticks and extension cables'
    Labels = 'hardware,smart-home'
    Body = @'
- [ ] Zigbee stick (Home Assistant Connect ZBT-2 or similar)
- [ ] Z-Wave stick, US version (Home Assistant Connect ZWA-2 or similar)
- [ ] Two short USB extension cables, to keep the sticks away from USB 3 ports
'@
  }
  @{
    Title = 'Buy the displays last'
    Labels = 'hardware,smart-home,waiting-on-hardware'
    Body = @'
Only after Home Assistant is running and the sensors are paired.

- [ ] Control tablet (check the Marketplace checklist in the plan)
- [ ] Information display (e-ink, ESP32 panel or a read-only tablet)
'@
  }
  @{
    Title = 'Server day: install Proxmox and the core services'
    Labels = 'software,waiting-on-hardware'
    Body = @'
Follow `docs/server-day-checklist.md` from the top, one step at a time.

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
    Labels = 'smart-home,waiting-on-hardware'
    Body = @'
- [ ] Pair the Shelly BLU H&T ZB over Zigbee
- [ ] Pair the Shelly Wave Plug US over Z-Wave, using the DSK PIN from the password manager
- [ ] Name the devices and areas with `docs/naming-scheme.md`
- [ ] Download a backup of each radio network
'@
  }
  @{
    Title = 'Switch the eero DNS to Pi-hole and test the streaming apps'
    Labels = 'network,waiting-on-hardware'
    Body = @'
- [ ] Test Pi-hole from one PC first by setting its own DNS
- [ ] Set the eero Custom DNS to Pi-hole, with a fallback, when nobody is online
- [ ] Open each streaming app on the TV and check it works
- [ ] Allowlist any blocked domain, or turn Custom DNS off to go back
'@
  }
  @{
    Title = 'Set up backups and run the restore drills'
    Labels = 'backup,waiting-on-hardware'
    Body = @'
- [ ] Schedule Proxmox backups to the external drive
- [ ] Back up photos and music to the external drive
- [ ] Restore a VM to a test VM
- [ ] Restore a few sample photos
- [ ] Run the power, eero reboot and DNS fallback drills (`docs/architecture.md`)
'@
  }
  @{
    Title = 'Download Wikipedia and maps, record checksums, make the cold copy'
    Labels = 'media,backup,waiting-on-hardware'
    Body = @'
Follow `docs/offline-library.md`.

- [ ] English Wikipedia with pictures, and the no-pictures version for the phone
- [ ] Maps for the United States and Canada, and the world if affordable
- [ ] Record SHA-256 checksums and commit `manifest.csv`
- [ ] Copy everything to the hard drive and store it safely
- [ ] Set reminders: refresh yearly, check the drive every 6 to 12 months
'@
  }
  @{
    Title = 'Move photos from Google Photos to Immich'
    Labels = 'photos,waiting-on-hardware'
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
    Title = 'Identify the spare Ubiquiti gear and decide about phase two'
    Labels = 'network,hardware,decision'
    Body = @'
Found a Ubiquiti EdgeRouter X, a round access point and a PoE injector (2026-12-08). Not part of the first build.

- [ ] Read the model name on the underside of the access point
- [ ] Read the output voltage on the PoE injector and each power adapter (24 V versus 48 V), and match adapters to devices
- [ ] Check the current controller software requirements for the access point model
- [ ] Before connecting anything: factory reset and update the firmware
- [ ] Decide whether to use it later (replace the eero, VLANs, per-device Pi-hole stats)

Do not plug the wrong adapter into a device. See `docs/network-plan.md` and `docs/devices.md`.
'@
  }
)

foreach ($i in $issues) {
  gh issue create --title $i.Title --body $i.Body --label $i.Labels
}

Write-Host 'Done. Open the Issues tab on GitHub to check.'
