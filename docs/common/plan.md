# Homelab plan for beginners

Prepared November 24, 2026, updated November 25, 2026. Prices are ballpark US figures, so check current listings before buying.

## How this plan maps to the phases

The docs in the repo are split by phase (see `docs/README.md`).

- **Phase 1: basic server functionality.** The mini PC, Proxmox, Pi-hole, Home Assistant, Immich, Forgejo, backups, the UPS and the radio sticks. This is what the shopping table below covers. It now also includes operations and monitoring (see `docs/phase_1/operations.md`).
- **Phase 2: adding functionality.** Extra services (`docs/phase_2/extra-services.md`), network performance (`docs/phase_2/network-performance.md`), Jellyfin and music, the offline library (Wikipedia and maps), displays, the smart mirror, Govee water leak sensors, remote access and the spare Ubiquiti gear.
- **Phase 3: fun, medium goals.** The Christmas tree and exterior lights, a live info dashboard, soil and garden sensors, ten more fun projects, a now playing display and record player recognition.
- **Phase 4: big lifts.** Ten long-term goals to be subdivided and prioritized later: offsite backup, local cameras, smart EV charging, a network rebuild, structured wiring, entry and access, a local voice assistant, power resilience, a NAS and local AI.
- **Common:** accounts, naming, security, source control and the move.

The sections below are labeled where they belong to phase 2.

## The plan in short

One small, quiet computer does everything. Proxmox is the operating system on it. It lets you carve the machine into separate virtual machines and containers, one each for Pi-hole, Home Assistant, the photo app and the media server. If you break one while learning, the others keep running.

### Software choices

- **Pi-hole** runs in a lightweight container (LXC). It is tiny.
- **Home Assistant** runs as a full VM using the official HAOS image. This is the easiest and best-supported route.
- **Immich** is the best Google Photos replacement. It has phone apps with auto-upload, face and object search, and shared albums. It runs in a Docker container inside a small VM.
- **Jellyfin** serves movies, shows and music to your TVs and phones. It is free, open source and needs no account. It replaces the earlier Plex idea. See the Media server section.
- **Forgejo** is your own git server, with a private GitHub repo as the offsite mirror. See the Source control section.
- **No remote access, by design:** nothing here is reachable from outside your home, so you never open ports on your router.

### Three things worth knowing up front

1. **RAID or mirrored drives are not a backup.** Follow the 3-2-1 idea: the live copy, a second copy on an external drive, and an encrypted cloud copy (Backblaze B2 costs a few dollars a month for a typical library). Your family photos are the one thing here you cannot replace.
2. **Pi-hole is a single point of failure.** If the server reboots, your whole house loses DNS and the internet seems down. Set a fallback DNS in your router, and do not experiment on the box while others are streaming. After the switch, open each streaming app on your TV to check it still works.
3. **Wire the server with Ethernet.** Wi-Fi works badly for servers.

## How it connects

- Internet → ISP modem → router and Wi-Fi. The router hands out Pi-hole as the DNS server.
- Router → Ethernet cable → the Proxmox server (one mini PC).
- Inside the server: Pi-hole (ad blocking), Home Assistant (smart home hub), Immich (photos and video), Jellyfin (movies, shows and music), Forgejo (git) and room for extras like Vaultwarden later.
- Hardware inside the server: a system SSD for Proxmox and the VMs, a 4 TB data SSD for photos, music and the offline library, and a Zigbee stick and a Z-Wave stick as the smart home radios.
- Backups: the hard drive is copied to an external USB drive (local copy) and to an encrypted cloud backup (offsite copy).
- Your devices (phones, TVs, PCs) connect through the router.

## Buying in order

| Step | Item | What to look for | Approx. cost |
| --- | --- | --- | --- |
| 1. Required | Server | A ready-made mini PC (or small prebuilt) with 16 GB RAM (32 GB preferred, or upgradable), Ethernet, at least 4 USB ports, Intel integrated graphics and a system SSD of 500 GB or more. A used small-form-factor desktop is an alternative | $250–400 |
| 1. Required | Ethernet cable | Cat6, long enough to reach the router | $5–10 |
| 2. Before moving photos | Data SSD | 4 TB SSD for photos, music and the offline library. SATA is about $320–330 and NVMe $550–1,000, so check the mini PC's slots and live prices | $320–1,000 |
| 2. Before moving photos | Backup and cold drive | External USB hard drive, 4 TB or larger, unplugged between backups. Also holds the offline copy | $80–110 |
| 3. Before trusting it | UPS | Line-interactive, 600–850 VA, pure sine wave, with a USB data port. See the UPS section | $70–120 |
| 4. Smart home radios | Zigbee stick | Home Assistant Connect ZBT-2 or similar, for your Zigbee devices | $30–50 |
| 4. Smart home radios | Z-Wave stick | Home Assistant Connect ZWA-2 or similar. Buy the version for your region (US Z-Wave runs on a different frequency than Europe's) | $40–65 |
| 4. Smart home radios | USB extension cables (2) | Keeps the sticks away from the server's USB 3 ports, which can interfere with the radios | $5–10 each |
| 5. Displays, buy last | Control display | Tablet, or a Raspberry Pi with a touchscreen. See the Displays section | $50–100 |
| 5. Displays, buy last | Info display | E-ink panel, ESP32 touch panel or a second read-only tablet. See the Displays section | $50–150 |
| 6. When a video library exists | Video drive | An external USB drive, sized to your video library plus about 50% growth. Not needed until you have video | $90–250 |
| Optional | 8-port gigabit switch | Only if your router is out of ports | about $20 |
| Optional | Cloud backup | Encrypted offsite copy, e.g. Backblaze B2 | a few dollars a month |

Steps 1–3 come to about $725–970 with a 4 TB SATA SSD, or up to about $1,640 with a 4 TB NVMe. With the two radio sticks ($80–135) the SATA build lands near $810–1,105. The two displays ($100–250) can push the high end past your $1,200 ceiling, so go lean on them if you want a buffer. A video drive is deferred until a video library exists, and adding it later costs roughly $90–250, so size it to what you own and revisit a NAS if the library gets large. Zigbee and Z-Wave are different radios, so you need one stick for each, and you can add the second later. Do not move your photos off Google until the backup drive is set up, because one drive can fail. SSD prices jumped in 2026 (see the Offline library section).

You can start with your existing ISP router. A managed switch, VLANs and a dedicated firewall like OPNsense or UniFi can come later, once you are comfortable.

## Security with no outside access

Not needing remote access removes most homelab risk, because the common problems come from exposing things to the internet.

- **Never forward ports on your router.** Turn off UPnP too, since it can open ports without you knowing.
- **No remote access for now.** The server is not reachable from outside your home. If you add remote access later, your preference is Tailscale, which needs no port forwarding. That would reverse the earlier "no remote-access tools" rule, so update this checklist then.
- **Use unique passwords.** Give Proxmox, Pi-hole, Home Assistant and Immich each a strong password from a password manager. Anyone on your Wi-Fi can reach those login pages.
- **Lock down your Wi-Fi.** Use WPA2 or WPA3 with a strong password, and put visitors on a guest network.
- **Keep it updated.** Proxmox, Home Assistant and Immich all ship security fixes, so check for updates about once a month.
- **Protect your backup.** Keep the external drive unplugged except when backing up, so one mistake or ransomware on a machine cannot hit both copies.

The trade-off: Immich uploads from your phone only while you are on your home Wi-Fi, so photos sync when you walk in the door. A separate network for smart-home devices (a VLAN) is a good later upgrade but not needed to start.

## Displays

Plan two displays: one touchscreen for controlling things and one for glancing at information. Buy them last, because they only work once Home Assistant is running and your sensors are paired. Prices are approximate.

| Option | Best for | Pros | Cons | Approx. cost |
| --- | --- | --- | --- | --- |
| Tablet (old iPad, old Android, or a basic new Android) | Control | Cheap or free, crisp touchscreen, Fully Kiosk Browser makes an always-on dashboard easy | Old iOS versions lose app support. A battery left plugged in 24/7 can swell | $0–100 |
| E-ink panel | Info | Very low power, readable in sunlight, no glow at night | Slow refresh, no real touch control, limited color, mostly DIY | $50–150 |
| ESP32 touch panel (ESPHome) | Control or info | Very cheap, fully local, low power, no battery | Small screen of a few inches, DIY setup, simple layouts | $20–60 |
| Raspberry Pi with a touchscreen | Control | No battery, fully local, runs a normal dashboard in a browser | More setup work, and you buy the Pi, screen, case and power supply | $100–200 |
| In-wall PoE touch panel | Control | One cable for power and data, built for 24/7 use, clean look | Most expensive, needs a cable run, and some models rely on the maker's cloud | $150–300 |
| LED matrix clock (such as a Ulanzi TC001 with Awtrix firmware) | Info | Cheap, glanceable, can run locally with custom firmware | Tiny display, scrolling text only, needs reflashing | about $50 |
| Spare monitor or TV with a small Raspberry Pi | Info | Big and readable across a room, reuses hardware | Wastes power if always on, and OLED panels can burn in | $50–100 |
| Google Nest Hub or Echo Show | Not recommended | Easy to set up | Sends data to the maker's cloud, which conflicts with your local-only goal | $50–250 |

### Recommended split

- **Control display:** a touchscreen tablet, wired to power in a spot you pass often, like the kitchen or entryway. If you want no battery at all, use a Raspberry Pi with a touchscreen instead.
- **Info display:** an e-ink panel built with ESPHome, which stays fully local. A cheap ESP32 touch panel or a second read-only tablet does the same job with less effort.
- **Order:** start with the control display, since it is useful right away. Add the info display later as a project.

### Display tips

- **Protect tablet batteries.** Put the tablet on a smart plug and have Home Assistant charge it only between about 40% and 80%. A lithium battery held at 100% for years is the main hardware fire risk in this plan.
- **E-ink suits information, not control.** It is good for weather, who is home, door and window status and a calendar. It is poor for tapping lights on and off.
- **Stay local.** Avoid displays that need the maker's cloud service. Check this before buying.
- **Dim at night.** Set screens to dim or turn off after dark so they do not glow in a hallway.

### Buying a control tablet on Marketplace

The tablet only has to run one dashboard, so you can aim at a narrow target. A reasonable price is about $50–100 for a decent older model. Used prices vary by model and region, so compare several listings. At that price a new budget Android or Fire tablet can be a better deal, so compare the two before committing.

**What to look for**

- **Screen size:** 8–10 inches. Smaller is hard to tap, and bigger is awkward on a wall.
- **iPads:** a standard iPad (not the cheapest, oldest ones), an iPad mini or an iPad Air from a recent-ish generation. The key is that it still gets a current iPadOS. Before you buy, look up the model's latest supported version and compare it with what the Home Assistant app requires.
- **Android:** a Samsung Galaxy Tab A or S series, a Lenovo Tab or a similar mainstream model. Avoid no-name brands, which are often stuck on old software with no updates.
- **Amazon Fire tablets:** cheap and they work well with Fully Kiosk Browser. They push Amazon ads and a lock-screen layer you will want to switch off. A new Fire HD on sale can beat a used tablet, since you get a fresh battery and a warranty.
- **Skip cellular models.** You do not need the extra cost or the blacklist risk.
- **Accessories:** budget for a charging cable and a mount. The tablet must stay plugged in.

**What to check before you pay**

- **Locks:** make sure the seller has signed out of their account. An iPad tied to an Apple ID (Activation Lock) or an Android tied to a Google account (factory-reset protection) can be unusable. Ask them to do a full reset in front of you, and walk away if they cannot.
- **Battery swelling:** look for a screen lifting at the edges, a bulging back or a case that does not sit flat. Do not buy a swollen one, because it is a safety risk.
- **Battery behavior:** run it off the charger for a few minutes and check that the percentage does not plunge. Heavy wear matters less here, because the tablet will live on power.
- **Screen:** check for dead pixels, burn-in marks and cracks. Open a white page and a black page, and swipe across every corner to check for dead or phantom touches.
- **Charging port:** wiggle the cable gently. A loose port gets worse over time.
- **Software:** confirm the OS version in Settings, and make sure it can run the Home Assistant app or a modern browser.
- **Ownership:** for an iPad, check the serial number on Apple's site. Meet in a public place and bring your own charger.

## UPS and battery backup

A UPS only needs to keep the server running long enough to shut down safely. A small one does that.

- **Type:** line-interactive. This is the standard home choice. Online (double-conversion) units are louder, hotter and pricier than you need.
- **Size:** 600–850 VA is plenty. The server, hard drive and router together probably draw about 40–70 W. Check the maker's runtime chart rather than the VA number, and expect roughly half an hour to an hour.
- **Waveform:** choose pure sine wave if the server is a full-size or small-form-factor desktop, because some modern power supplies dislike cheaper simulated output. A mini PC with a power brick is usually fine either way.
- **USB data port:** make sure it has one, so the server can talk to the UPS.
- **Plug in the router and modem too.** Otherwise the internet drops in an outage even though the server stays up, and Pi-hole cannot answer anything.
- **Set up automatic shutdown.** The free tool NUT (Network UPS Tools) lets Proxmox shut everything down cleanly when the battery runs low. Home Assistant also has an integration to show battery status. This turns a UPS into real protection.
- **Keep heaters and laser printers off it.** They draw too much power.
- **Expect to replace the battery every 3–5 years.** Buy a model with a user-replaceable battery.
- **Optional:** a small 12 V mini DC UPS (about $30–60) can power just the router or modem, if you want the internet to stay up without a full UPS.
- **Brands to compare:** APC, CyberPower and Eaton. Prices vary a lot, so check current listings.

## How future-proof is it

This build should serve a home for years, with a few known limits. A sensible upgrade path is a second mini PC for redundancy, or a dedicated NAS if your library outgrows one drive, without redoing what you have built.

### What holds up well

- **The software is portable.** Proxmox runs on ordinary x86 hardware, so you can restore your VMs onto a newer machine if the server dies or you outgrow it. Immich and Home Assistant keep their data in standard formats, so you are not locked in.
- **The hardware is upgradeable.** RAM and SSDs are swappable, and an 8th-gen or newer Intel CPU handles this workload for years.
- **Storage has headroom.** A 4 TB drive gives your 1 TB library about four times the space. Growing past that means swapping in a bigger drive and copying over.
- **The radios are mature standards.** Zigbee and Z-Wave are widely supported, and the Home Assistant Connect sticks can be updated through firmware. Check the exact model for Thread and Matter support when you buy.
- **Gigabit Ethernet is plenty.** Nothing here comes close to saturating it.

### Where it will pinch

- **Single drive, no redundancy.** The plan relies on backups rather than a mirror. A mini PC with one data SSD cannot mirror. If you later want a mirrored pair, a NAS (Option B) is the upgrade.
- **The first photo import is slow.** Immich's face recognition and video transcoding are the heaviest load, and an older CPU will take a while on your 1 TB library. It is a one-time cost, and new photos are light work afterward.
- **Used hardware has age.** Expect to replace the server in roughly 5–8 years.
- **One box is a single point of failure.** If it dies, the house loses Pi-hole and Home Assistant until you restore from backup. A second small machine later can reduce that.

## Setup and organization tips

A little structure up front saves the most pain later. Most homelab trouble comes from forgetting what you changed, not from the hardware.

### Before the hardware arrives

- **Check your router.** Log in and confirm it can reserve a fixed address for a device (often called a DHCP reservation) and lets you change the DNS server. Pi-hole needs both. If it cannot, you may need a different router or a small change in how Pi-hole is set up.
- **Make a USB installer.** You need a second computer, a USB stick of 8 GB or more, and a free tool such as balenaEtcher to put the Proxmox installer on it.
- **Pick a spot for the server.** Choose a place near the router with airflow and little dust, away from heat. Plan to plug it into the UPS.
- **Start a notes doc.** Record the server's fixed address, what each VM or container is for, and what you changed and when. Do not store passwords there. Use a password manager.

### First-day settings

- **Turn on virtualization in the BIOS.** It is usually called Intel VT-x or Virtualization Technology. Proxmox will not run VMs without it.
- **Set the server to power on after a power cut.** The BIOS setting is often called "AC power recovery" or "restore on AC power loss." Without it, the server stays off after an outage.
- **Give the server a fixed address.** Reserve one in your router, and use the same address inside Proxmox.
- **Update the BIOS if it is very old.** Do this once, before you put your data on the machine.

### Keeping it organized

- **Use clear names.** Name each VM or container for its job, such as `pihole`, `homeassistant` and `immich`, rather than defaults like `ct101`.
- **Use a number pattern for IDs.** For example, 100s for infrastructure, 200s for apps and 900s for tests. It keeps the Proxmox list readable as it grows.
- **Put notes on each VM.** Proxmox has a notes field for each one. Write what it does and any special setup.
- **Keep photos and system data on separate drives.** The SSD holds Proxmox and the VMs, and the hard drive holds the photo library. A problem with one does not touch the other.
- **Label the hardware.** Mark the server, the UPS and each cable at both ends, and write which USB stick is Zigbee and which is Z-Wave.

### Working safely

- **Change one thing at a time.** Test after each change, so you know what broke something.
- **Take a snapshot before risky changes.** Proxmox can snapshot a VM in seconds, and rolling back is quick. Do it before updates and before trying new settings.
- **Back up the VMs themselves.** Proxmox can schedule backups of whole VMs to the external drive, which is separate from the photo backup.
- **Test a restore early.** Restore one small backup to confirm it works before you depend on it.
- **Check drive health.** Proxmox shows SMART health for each drive. Look at it monthly and replace a drive that reports warnings.
- **Do not experiment on the live box.** Pi-hole and Home Assistant run your home, so try new ideas in a separate test VM.

### Moving your Google photos

- **Use Google Takeout to export.** Export your library in large chunks, and keep the original files until the import is checked.
- **Expect messy metadata.** Takeout stores dates and locations in separate files, so a plain import can scramble photo dates. Look for an import tool made for Takeout, such as the community tool immich-go, and check its current instructions before you start.
- **Import a small batch first.** Check that dates, albums and video playback look right before importing the rest.
- **Delete from Google last.** Wait until the photos are on the data SSD and on the backup drive.

## Source control

Use Forgejo on your own server as the main home for your configs and docs. Use a private GitHub repo as the starting home now, and as the offsite copy later. Forgejo is a lightweight, community-run fork of Gitea. It feels like GitHub and fits your local-first goal.

### Why Forgejo, with GitHub alongside

- **GitHub:** no setup, free private repos and offsite by default. Your files live on someone else's cloud, so keep secrets out.
- **GitLab:** powerful, but heavy to self-host and overkill for one person.
- **Gitea and Forgejo:** lightweight and GitHub-like. Forgejo is the community-governed fork. Check both projects' current status before you commit to one.

### Two rules

- **Do not let the only copy live on the server it describes.** If the server dies, the repo holding your configs dies with it. Back up the Forgejo VM like your others, and mirror the repos to a private GitHub repo. Forgejo can push mirrors automatically.
- **Keep secrets out of git.** Home Assistant's `secrets.yaml`, API keys, passwords and Wi-Fi credentials go in a `.gitignore` file. Commit a `secrets.example.yaml` with fake values so you remember what is needed.

### What belongs in git

- **Yes:** Home Assistant YAML (configuration, automations, dashboards), ESPHome files, Docker compose files (for Immich), your notes and docs, Pi-hole settings exports and your setup checklist.
- **No:** the backups themselves, which are large binary files that may contain secrets. They stay on the backup drive and the cloud backup. Photos and videos stay out too.
- **Layout:** start with one `homelab` repo with folders such as `homeassistant/`, `esphome/`, `docker/` and `docs/`. Split it later if you want.

### Start now, before you have a server

1. **Install Git.** On Windows, download Git for Windows from git-scm.com, or run `winget install --id Git.Git -e` in PowerShell. On a Mac, run `xcode-select --install`. On Linux, run `sudo apt install git`. Close and reopen the terminal, then run `git --version` to check.
2. **Tell Git who you are.** Run these two commands once, with your own name and email:

   ```powershell
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
3. **Make the folder and the repo.** Run these commands:

   ```powershell
   mkdir homelab
   cd homelab
   git init -b main
   ```
4. **Add your first files.** In that folder, use a text editor to create a `README.md` and a `.gitignore` file. Put these lines in `.gitignore`:

   ```text
   secrets.yaml
   .env
   *.key
   ```
5. **Make the first commit.** From inside the folder:

   ```powershell
   git add .
   git commit -m "First commit"
   ```
6. **Create a private GitHub repo.** Make it empty, with no README. Then connect your folder to it and upload. Replace the address with the one GitHub shows you:

   ```powershell
   git remote add origin https://github.com/YOUR-USERNAME/homelab.git
   git push -u origin main
   ```
7. **Repeat as you work.** Run `git add .`, then `git commit -m "what changed"`, then `git push`. On Windows, a sign-in window opens in your browser the first time you push.

### Which terminal to use

Use PowerShell on your Windows PC. Windows Terminal is a nicer window for it. Git commands are the same on Windows, Mac and Linux. You will meet a Linux terminal later, when you connect to the server with SSH, but you do not need it to start.

### Setting up GitHub

- **Secure the account first.** Turn on two-factor authentication under Settings, then Password and authentication. A passkey or an authenticator app is better than SMS.
- **Keep your email private.** Under Settings, then Emails, turn on "Keep my email addresses private". Use the `noreply` address GitHub gives you for your commits: `git config --global user.email "YOUR-NOREPLY-ADDRESS"`.
- **Create the repo.** Name it `homelab` and set it to **Private**. Leave "Add a README", ".gitignore" and "license" unchecked, because you already have those files locally and a non-empty repo causes push errors.
- **Connect and push.** Use `git remote add origin ADDRESS` and `git push -u origin main`, or do it in VS Code (next section).
- **If a secret is ever committed,** treat it as leaked. Change the credential first, then clean up the repo. Deleting the file later does not remove it from history.

### Using VS Code instead of the terminal

VS Code works on the same repo, so terminal commands and the Source Control panel can be mixed freely.

- **Open the folder.** Use File, then Open Folder, and pick `homelab`.
- **Commit.** The Source Control icon in the left bar lists changed files. Stage with the `+`, type a short message and click Commit.
- **Upload.** Click Sync Changes or Push to send commits to GitHub.
- **Publishing from VS Code.** If you use "Publish to GitHub", choose Private when it asks, and check the repo name it creates.
- **Check before you commit.** Glance at the staged files and make sure `secrets.yaml` or any other sensitive file is not in the list.
- **Check your commit email.** Run `git config --global user.email` in the VS Code terminal and confirm it shows your `noreply` address.
- **YAML extensions.** The "YAML" extension from Red Hat checks YAML syntax, and the "Home Assistant Config Helper" extension helps with Home Assistant files. They catch indentation mistakes early. Check the Extensions panel for current options.

### If the browser sign-in closes right away

The window closing quickly does not always mean failure. Work through these in order:

1. **Check if it worked.** Run `git push -u origin main` again. "Everything up-to-date" or files uploading means you are done.
2. **Clear old saved logins.** Open Windows Credential Manager, choose Windows Credentials, and remove entries that start with `git:https://github.com`. Try again.
3. **Confirm the sign-in helper.** `git config --global credential.helper` should print `manager`. If it is blank, set it with `git config --global credential.helper manager`.
4. **Use a code instead of a pop-up.** Try `git config --global credential.gitHubAuthModes device`, then push and enter the code at github.com/login/device. Check the Git Credential Manager docs if the setting name errors.
5. **Use the GitHub CLI.** Run `winget install --id GitHub.cli -e`, reopen PowerShell and run `gh auth login`. Or sign in through VS Code.

### If GitHub does not show your files

- **Check you made a commit.** `git log --oneline` should list at least one. Staged files that are not committed do not upload.
- **Check you pushed.** `git status` saying you are ahead of origin, or a Sync Changes button with a number, means commits are still local.
- **Check the remote.** `git remote -v` should show your GitHub repo address. A wrong address sends files somewhere else.
- **Check the branch.** Use the branch dropdown on the repo page. If your files are on `master` or another branch, switch to it or run `git branch -M main` and push again.
- **Check which repo you are looking at.** If VS Code published a new repo, it may have a different name or visibility than the one you created by hand.
- **Refresh the page.** An empty repo page can show old setup instructions until you reload.

### Moving to Forgejo later

Once the server runs, install Forgejo in its own container or VM and create a private repo there. Add it as a second remote with `git remote add forgejo ADDRESS`, then push to it. Keep GitHub as the offsite mirror. Your history moves with the repo.

## Media server (Jellyfin)

Jellyfin will serve movies, shows, music and other media to your TVs and phones. You have no library yet, so nothing needs to be bought for it today.

### Why Jellyfin

- It is free and open source, with no paid tiers and no required account. Users and passwords live on your server.
- Hardware transcoding is free. Plex charges for it, and Plex also requires an online account.
- It fits the local-first goal. Forward no ports, and keep Jellyfin's automatic port mapping (UPnP) off, along with UPnP on the eero.
- The trade-off is fewer polished apps than Plex. Your one TV is a Samsung Smart TV. Jellyfin has an official app in Samsung's Tizen store for models from 2021 or later, though it launched in a limited set of markets first. Older Samsung TVs can sideload it. Check your TV's model year and search the store for Jellyfin before relying on it. A small streaming device is the fallback.

### What it needs

- **A CPU with integrated graphics.** Choose one without an "F" suffix (for example i5-8500, not i5-8400F). Direct play needs very little CPU, and the integrated GPU handles transcoding.
- **Its own container or VM** named `jellyfin`, with a fixed address. Its web port is 8096 on your home network.
- **Storage:** music fits on the data SSD. Video, if it ever grows, goes on an external drive, kept off the photo storage.

### Music first

You have about 150 GB of music, and that is where Jellyfin starts.

- **Where it lives:** its own folder on the data SSD, separate from the photos. It is small enough that no extra drive is needed.
- **Space:** photos (about 1 TB) plus thumbnails plus music (about 150 GB) is roughly 1.5 TB. A 4 TB data SSD is comfortable. A 2 TB drive works but stays near full.
- **Tags matter.** Check artist, album, year, track number and cover art before importing. A free tagging tool such as MusicBrainz Picard can fix messy files.
- **Folder layout:** `Artist / Album / 01 - Track.flac`.
- **Listening:** Jellyfin's web page and phone apps play it at home. There is no remote access, so download albums to your phone over home Wi-Fi to listen elsewhere.
- **Backups:** include the music in the external drive backup. Buying it again costs money, and a cloud copy is cheap at this size.
- **Spotify stays separate.** Spotify content cannot be added to Jellyfin.

### Streaming services stay separate

Netflix, Hulu, HBO Max, Prime Video, Disney+, YouTube, YouTube TV and Paramount lock their content to their own apps. None of it can go into Jellyfin, and Jellyfin does not replace them. Keep using those apps on your TV. Once Pi-hole is the network's DNS, open each one and check it still works. If one breaks, allowlist the domain it needs in Pi-hole, or turn Custom DNS off in the eero app.

### Growing the library

- **Discs you own,** ripped to files. Check the rules where you live, because copying discs can be restricted.
- **DRM-free purchases,** such as music from stores that sell plain files.
- **Home videos** and your own recordings.
- **Public-domain and Creative Commons** material.
- **Not possible:** purchases locked inside a streaming service's own app.
- **Folder layout:** one folder per movie, one per show with a folder per season, and artist and album folders for music. The repo's `docs/phase_2/media-library.md` has the patterns.

### Backups for media

Photos are irreplaceable and media mostly is not, so they get different treatment. Photos get three copies. Jellyfin's database and settings go in the Proxmox VM backups. Media files get no cloud copy. Keep your original discs or purchase records, and copy to the external drive only if there is space.

## Offline library (Wikipedia and maps)

You want English Wikipedia and offline maps kept on your own hardware.

- **Wikipedia:** Kiwix serves ZIM files. English Wikipedia is about 127 GB with pictures, 52.7 GB without, and 14.4 GB introductions only (measured September 2026). The plan is the full version on the server and the no-pictures version on a phone.
- **Maps:** OpenStreetMap data through offline apps such as CoMaps, Organic Maps and OsmAnd. The United States and Canada are required, and the whole world if affordable.
- **Where it lives:** a small `kiwix` container on the server, with the files in `offline/` folders on the data SSD.
- **Cold storage:** keep a copy on an external hard drive, not an unpowered SSD. Keep a SHA-256 manifest in git, check the drive every 6 to 12 months, keep two copies, and replace drives about every 5 years. Do not use FAT32.
- **Replaceable:** these files can be downloaded again, so they rank below photos and music for backups.
- **Issues:** check your internet plan for data caps before downloading, and refresh the files about once a year.

### SSD prices and your 4 TB plus 2 TB idea

You want a 4 TB and a 2 TB SSD to be future proof. SSD prices jumped in 2026 because of an AI-driven flash shortage (December 2026, approximate, varies widely): 2 TB NVMe $210 to $450, 4 TB NVMe $550 to $1,000, 4 TB SATA about $330, 1 TB NVMe roughly $100 to $240, and a 4 TB hard drive about $80 to $110. The two NVMe drives could cost $760 to $1,450, which strains the $1,200 ceiling. The offline library fits on the 4 TB drive, so a second 2 TB SSD is poor value. A cheaper mix is a 4 TB SATA SSD plus a 1 TB NVMe for the system, and a cold hard drive for the offline copy. Decide against live prices. See `docs/phase_2/offline-library.md`.

**Decision (December 6, 2026):** one 4 TB SSD for data plus one hard drive for backups and the cold copy. Proxmox goes on the SSD that comes with the mini PC, if it has one. The second 2 TB SSD is dropped for now. Choose SATA or NVMe by the mini PC's slots and live prices.

## Spare network gear (EdgeRouter X and access point)

You found a Ubiquiti EdgeRouter X, a round Ubiquiti access point and a PoE injector on December 8, 2026. They are not part of the first build.

- **What they could do:** replace the rented eero and save the rental fee, give Pi-hole per-device stats by handing it to devices directly, and support separate networks (VLANs) for smart devices.
- **Why wait:** a misconfigured router takes the whole house offline. The access point needs Ubiquiti's controller software, and older models may not work with current software. One access point may cover less than the eero mesh.
- **Safety:** Ubiquiti uses different PoE types (24 V and 48 V). Read each label and match adapters to devices before plugging anything in. Factory reset and update the firmware before connecting to the internet.
- **Decision:** keep the eero for now. Revisit after the server and UPS are running. Identify the access point model and the injector voltage in the meantime.

## Phase 2: smart mirror

A mirror with a screen behind it, showing the time, your calendar, the weather and news. The data comes from the web, not from sensors. You own none of the hardware yet.

- **How it works:** MagicMirror² runs in a container on the server and builds the page. A Raspberry Pi behind the mirror runs a fullscreen browser pointed at it. If the Pi breaks, you swap a cheap Pi.
- **Data:** a private calendar link, a weather module, and a few news feeds. Keep the calendar link and any API keys in the password manager, never in git.
- **Display:** brightness matters most, because only a fraction of the light passes through the mirror. Look for 300 nits or more. A monitor is simpler than a TV.
- **Mirror:** film (cheapest, about $10 to $30), acrylic, glass or glass smart mirror. Order to the visible screen area plus 2 cm on each side.
- **Pi:** a Raspberry Pi 5 (1 GB) is about $45 and a Pi 4 (2 GB) about $67.50 as of late 2026. Pi prices have risen this year.
- **Budget:** extra to the $1,200 ceiling, roughly $135 to $510. Only the Pi prices were checked.
- **When:** after the core system runs.
- **Details:** `docs/phase_2/smart-mirror.md` and `docs/phase_2/smart-mirror-shopping-list.md` in the repo.

## Phase 2: water leak sensors (Govee)

Reserved space for Govee water leak sensors. Models and counts are not known yet.

- **How they work:** Govee leak sensors talk to a Wi-Fi gateway that sends app alerts through Govee's cloud. The sensors work on their own with the Govee app, even before the server exists.
- **Routes into Home Assistant:** a community cloud integration, a local rtl_433 dongle with MQTT (for 433 MHz models such as the H5054), the official Govee Bluetooth integration (check its supported list), or Zigbee and Z-Wave leak sensors instead.
- **Design rule:** leak sensors are safety devices. Keep the gateway's own alerts as one layer, Home Assistant as a second, and add a local audible alarm.
- **Local-first note:** the gateway depends on Govee's cloud.
- **Details:** `docs/phase_2/water-sensors.md` in the repo.

## Phase 3: Christmas tree

Automate a dumb Christmas tree with a smart plug that Home Assistant switches on a schedule. It builds on a working phase 1, and you own no hardware for it yet.

- **Plan:** start with a Z-Wave or Zigbee plug (possibly the Wave Plug US you own). Turn the tree on at dusk and off at bedtime, and add a dashboard card.
- **Check first:** the tree's total watts against the plug rating, and whether a pre-lit tree's controller comes back on by itself after power returns.
- **Later options:** WLED lights for colors and effects, or ready-made smart lights (check each one's Home Assistant support).
- **Safety:** schedule an off-time, keep the plug visible, and water a real tree daily.
- **This season:** a basic outlet timer covers the schedule with no setup.
- **Exterior lights:** strings of outdoor lights need outdoor-rated plugs, GFCI outlets, a check of each plug's rated temperature range against winter lows, and a load check. Your Wave Plug US is indoor only. Choose the hardware after the move.
- **Details:** `docs/phase_3/christmas-tree.md` and `docs/phase_3/exterior-lights.md` in the repo.

## Phase one additions: operations and monitoring

Added December 11, 2026. Details in `docs/phase_1/operations.md`.

- Uptime monitoring (Uptime Kuma) and alert routing, with more than one path for important alerts.
- A hardening baseline: two-factor on Proxmox, SSH keys, the firewall and automatic updates.
- Drive, temperature and UPS health alerts.
- Backup retention, verification, a quarterly restore test and a printed recovery kit.
- A nightly export of non-secret configs to git.
- A file share and automatic backup of your Windows PC.
- Local DNS names and a household start page.
- A Home Assistant basics pack: presence, low-battery alerts, an energy dashboard from the Wave Plug and two scenes. Choose the Zigbee channel before pairing.
- Immich family setup.
- A baseline network speed test.

## Phase 2 additions: extra services and network performance

Added December 11, 2026. Details in `docs/phase_2/extra-services.md` and `docs/phase_2/network-performance.md`.

- Paperless-ngx document archive, backed up like photos.
- Energy monitoring with a panel monitor installed by an electrician after the move.
- Home safety alerts: freeze, open doors and reporting alarms. Certified standalone alarms stay.
- Local HTTPS names with a reverse proxy, late and optional.
- Audiobooks, ebooks and podcasts for DRM-free files.
- Household apps (recipes, shopping list, inventory) and a household wiki.
- A private calendar and contacts server, best after remote access.
- Network and Wi-Fi performance: baseline, find the bottleneck, tune, and re-test every quarter.
- **Parked, not in the plan:** local camera recording (Frigate) and a local voice assistant.

## Sensors and capacity

- **Sensor counts:** `docs/common/sensor-plan.md` is a per-room template. A typical three-bedroom home works out to about 9 temperature sensors, 8 door contacts, 5 motion sensors, 9 leak sensors and 10 plugs, before subtracting what you own. Fill it in from the new floor plan.
- **RAM:** with the added services, prefer a mini PC with 32 GB of RAM or one that can be upgraded to it.

## Phase 3 additions: info dashboard and garden sensors

Added December 17, 2026.

- **Live info dashboard:** scores, headlines and info matched to your interests, driven by a parameters file in the repo. Sports from the community TeamTracker integration (it uses ESPN's unofficial scoreboard endpoints, so it can break), news from RSS feeds and a feed reader. Details in `docs/phase_3/info-dashboard.md`.
- **Soil and garden sensors:** indoor and outdoor plants, pots and beds reporting to Home Assistant. Soil sensors are indicative, not precise, and readings vary by brand, so calibrate. Options are Zigbee, Ecowitt with a gateway, Bluetooth, and ESPHome. Hold purchases until after the move. Details in `docs/phase_3/garden-sensors.md`.

## Phase three: ten fun projects, now playing and records

Added December 26, 2026. Details in `docs/phase_3/fun-projects.md`, `docs/phase_3/now-playing-display.md` and `docs/phase_3/vinyl-recognition.md`.

- **Fun projects:** lighting scenes, appliance cycle alerts, a movie night scene, a family photo frame from Immich, multi-room music with Music Assistant, climate comfort automations, air quality and a weather station, guest mode, window coverings and a local game server.
- **Now playing display:** a screen outside the office showing the current song, the last ten songs and a "today's vibe" line. Spotify closed its audio features endpoints to new apps in 2024, so the vibe comes from tags, local analysis of owned files, or a language model.
- **Record player recognition:** no recognizer is fully local, because fingerprints are matched against online databases. Options are the Vinyl Listener Home Assistant app, Spindle, a Music Assistant provider, and an album-first approach, with NFC tags on sleeves as a local fallback. A line feed with a phono preamp beats a microphone.

## Phase four: ten big lifts

Added December 26, 2026. Staged checklists in `docs/phase_4/big-lifts.md`.

Offsite backup and redundancy, local cameras (Frigate), smart EV charging and energy management, a network rebuild, structured wiring, entry and access, a local voice assistant, power resilience, NAS and storage expansion, and local AI services. Each will be subdivided and prioritized later, one at a time, after phases 1 and 2 are stable.

## Suggested build order

1. Install Proxmox and give the server a fixed IP address.
2. Add Pi-hole and point your router's DHCP at it, with a fallback.
3. Add Home Assistant, then your Zigbee stick and devices.
4. Add Immich, test with one phone, then import your Google Takeout.
5. Set up backups and work through the security checklist before you trust it with everything.
6. Add Jellyfin once you have a few media files, and test playback on a TV.

## Decisions and open questions

- Budget ceiling: $1,200, which leaves room for every optional item.
- Library size: about 1 TB today. A 4 TB drive gives about four times that, and the backup drive must be at least as large.
- Smart home radios: your devices use both Zigbee and Z-Wave, so the plan includes one stick for each.
- Displays: one for controlling things and one for information. You have no spare tablet, so you plan to look on Marketplace.
- Source control: Forgejo on the server, with a private GitHub repo as the starting home and later the offsite mirror.
- Photo storage: Option A, one box (decided November 25, 2026). You settled on a ready-made mini PC with SSDs, with no 3.5" hard drive, on November 27, 2026. A separate NAS stays an option if the library grows large.
- Media server: Jellyfin, chosen November 25, 2026. Plex is out of the plan.
- TV: one Samsung Smart TV. Its model year decides whether the Jellyfin app is in the store or needs sideloading.
- Streaming services stay separate from Jellyfin. Test them after the Pi-hole switch.
- Media library: about 150 GB of music to start, stored on the data SSD. No video yet. A video drive is deferred until a library exists.
- Remote access: none for now. If added later, Tailscale is your preference (noted December 4, 2026).
- Offline library: English Wikipedia with Kiwix, and maps for the United States and Canada (world if affordable), with a cold hard drive copy.
- SSD plan: one 4 TB SSD plus a hard drive for backups and the cold copy, decided December 6, 2026. The second 2 TB SSD is dropped for now.
- Spare gear: a Ubiquiti EdgeRouter X, round access point and PoE injector, noted December 8, 2026. A phase 2 option. The eero stays for now.
- Phase 2: smart mirror with MagicMirror on the server and a Raspberry Pi display, web data only. No hardware yet. Added December 8, 2026.
- Water leak sensors: Govee, reserved as phase 2. Models and the Home Assistant route are open. Added December 9, 2026.
- Docs are split into common, phase 1 and phase 2. Added December 9, 2026.
- Phase 3: automate a dumb Christmas tree with a smart plug. Added December 10, 2026.
- Added December 11, 2026: ten operations ideas to phase 1, eight extra services and a network performance item to phase 2, and a per-room sensor plan. Local cameras and a local voice assistant are parked.
- Added December 17, 2026: a live info dashboard and soil and garden sensors, both in phase 3.
- Added December 26, 2026: all ten phase 3 ideas, all ten phase 4 ideas, a now playing display and record player recognition.
