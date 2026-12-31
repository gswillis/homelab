# Architecture

Last updated: 2026-12-26 (all phase 3 and phase 4 ideas added, now playing display and record player recognition)

This is the design reference to check before spending any money. Each decision is recorded with the choice, the reasons, the cost if it turns out wrong, and what would change it. Update it whenever a decision changes.

## Phases

- **Phase 1: basic server functionality.** Network, the mini PC, Proxmox, Pi-hole, Home Assistant, Immich, Forgejo, backups and power, plus operations and monitoring (`docs/phase_1/operations.md`). Checklist: `docs/phase_1/server-day-checklist.md`.
- **Phase 2: adding functionality.** Jellyfin, the offline library, displays, the smart mirror, Govee water sensors, remote access, spare gear, extra services (`docs/phase_2/extra-services.md`) and network performance (`docs/phase_2/network-performance.md`). Checklist: `docs/phase_2/phase-2-checklist.md`.
- **Phase 3: fun, medium goals.** The Christmas tree and exterior lights (`docs/phase_3/christmas-tree.md`, checklist `docs/phase_3/phase-3-checklist.md`), a live info dashboard (`docs/phase_3/info-dashboard.md`) and soil and garden sensors (`docs/phase_3/garden-sensors.md`). Ten more fun projects (`docs/phase_3/fun-projects.md`), a now playing display (`docs/phase_3/now-playing-display.md`) and record player recognition (`docs/phase_3/vinyl-recognition.md`) were added on 2026-12-26. The ranking is in `docs/common/ideas-phase-3-4.md`.
- **Phase 4: big lifts.** Long-term goals such as offsite backup, local cameras, smart EV charging and a network rebuild, to be subdivided and prioritized later. See `docs/phase_4/phase-4-overview.md`, `docs/phase_4/big-lifts.md` and `docs/phase_4/phase-4-checklist.md`.
- **Common:** decisions and notes that apply to every phase.

Each decision below has a **Phase** line. Phase 2 starts only after the phase 1 checks pass, and phase 3 builds on a working phase 1.

## Goals and constraints

- Local first, with no outside access. No port forwarding, no remote-access tools.
- Replace Google Photos. About 1 TB of photos and videos today.
- Phase 1: run Pi-hole, Home Assistant, Immich and Forgejo.
- Phase 2: add Jellyfin (movies, shows, music), an offline library, a smart mirror and water leak sensors.
- Devices: Zigbee and Z-Wave sensors, Govee water leak sensors (phase 2), plus two displays (one for control, one for information).
- Budget ceiling: $1,200.
- Network: a rented eero, connected to an owned modem.
- You are moving soon, location unknown, so location-dependent decisions are held (see `docs/common/moving-plan.md`).
- Beginner skill level, so favour simple and recoverable over clever.
- You will experiment on this system, and the photos are irreplaceable. Keep those two facts in mind for every decision.

## The big question: where do the photos live?

There are three realistic layouts. This is the most expensive decision to get wrong, so it comes first.

### Option A: one box (photos on the server) - chosen

One Proxmox server runs everything. The photo library sits on a data SSD inside it, and backups go to an external hard drive.

```mermaid
flowchart TB
    NET["Internet - owned modem"] --- EERO["eero"]
    EERO -->|"Ethernet"| SERVER

    subgraph SERVER["Proxmox server - mini PC"]
        PIHOLE["Pi-hole"]
        HA["Home Assistant"]
        IMMICH["Immich"]
        FORGEJO["Forgejo"]
        JELLYFIN["Jellyfin - movies, shows, music"]
        KIWIX["Kiwix - Wikipedia and maps"]
        MAGIC["MagicMirror - calendar, weather, news"]
        SSD["SSD - Proxmox and VMs"]
        DATA["Data SSD 2 to 4 TB - photos and music"]
        MEDIA["External drive - video, added later if needed"]
        ZB["Zigbee stick"]
        ZW["Z-Wave stick"]
    end

    DATA --> BACKUP["External hard drive - backups and offline copy"]
    DATA --> CLOUD["Encrypted cloud copy"]
    TV["Samsung Smart TV"] -->|"stream over home network"| JELLYFIN
    JELLYFIN -->|"music"| DATA
    KIWIX -->|"serves ZIM and map files"| DATA
    MIRROR["Smart mirror - display and Pi"] -->|"shows the page"| MAGIC
    MAGIC -.->|"fetches web data"| NET
    LEAK["Govee leak sensors and gateway"] -.->|"alerts, route to be decided"| SERVER
    DATA -.->|"offline library copy"| BACKUP
    JELLYFIN --> MEDIA
    MEDIA -.->|"optional copy"| BACKUP
    UPS["UPS"] -.-> SERVER
    UPS -.-> EERO
    UPS -.-> NET
    AWAY["Phone away from home"] -.->|"Tailscale - later, optional"| SERVER
```

### Option B: server plus a separate NAS - not chosen for now

A small Proxmox box runs the services. A 2-bay NAS holds the photos on two mirrored drives. Immich runs either on the NAS (in Docker) or on the server with the library on the NAS.

```mermaid
flowchart TB
    NET["Internet - owned modem"] --- EERO["eero"]
    EERO -->|"Ethernet"| SERVER
    EERO -->|"Ethernet"| NAS

    subgraph SERVER["Proxmox server - mini PC"]
        PIHOLE["Pi-hole"]
        HA["Home Assistant"]
        FORGEJO["Forgejo"]
        SSD["NVMe SSD - OS and VMs"]
        ZB["Zigbee stick"]
        ZW["Z-Wave stick"]
    end

    subgraph NAS["2-bay NAS"]
        IMMICH["Immich in Docker"]
        JELLYFIN["Jellyfin in Docker"]
        MIRROR["2 x 4 TB mirrored - photo library"]
    end

    TV["TVs and streaming devices"] -->|"stream over home network"| JELLYFIN
    MIRROR --> BACKUP["External USB drive"]
    MIRROR --> CLOUD["Encrypted cloud copy"]
    UPS["UPS"] -.-> SERVER
    UPS -.-> NAS
    UPS -.-> EERO
    UPS -.-> NET
```

### Option C: server with a USB drive for photos

Rejected. USB drives can sleep or disconnect, and passing them to a VM adds fragile steps. Not worth saving a few dollars.

### Comparison

| | Option A: one box | Option B: server plus NAS |
|---|---|---|
| Rough cost | about $680 to $1,135 before the 2026 SSD price jump. See D3 | about $925 to $1,545 |
| Fits the $1,200 ceiling? | Yes, with room | Only with lean choices. The top end does not fit |
| Boxes to run and learn | One | Two |
| Photos survive a server experiment gone wrong | Only through backups | Yes. The NAS is separate from the experiments |
| Drive failure | Restore from backup. Downtime until restored | A mirror keeps running. Backups still needed |
| Power use | One machine, lower | Two machines, higher |
| Immich first import | Faster, with a desktop CPU | Slower on a NAS CPU, but it works CPU-only |
| Upgrade path | Add a NAS later | Add a bigger NAS or more bays later |
| Biggest risk | One box holds everything | Cost and complexity |

Cost notes: Option A is the server ($250 to $400), a 4 TB data SSD ($320 to $1,000, see D3), a backup drive ($80 to $110), a UPS ($70 to $120), radio sticks and cables ($80 to $135) and displays ($100 to $250). Option B swaps the server for a smaller one ($150 to $300) and adds a 2-bay NAS ($255 to $390 diskless), a second photo drive and a bigger UPS. Retail reviews in autumn 2026 put 2-bay NAS boxes in that range, with the UGREEN DXP2800 listing near $390 but often selling for less. Prices move, so confirm before buying.

### Recommendation

Start with **Option A**, and design it so a NAS can be added later:

- It fits your budget with room for a UPS and backups, which matter more than a second box.
- You are a beginner, and one box is easier to learn.
- Backups cover the main risk of one box. The external drive and cloud copy are what protect the photos.
- A separate NAS can be added later. Moving the library means copying files and repointing Immich, which is doable but plan the steps.

Choose **Option B now** only if all of these are true:

- You can afford it without cutting the UPS, backup drive or cloud copy.
- You expect to break and rebuild the server often, and want the photos kept out of that.
- You want mirrored drives from the start.

Your ready-made mini PC has no 3.5" bay, so photos and music live on a data SSD. If the library outgrows it, a NAS (Option B) is the upgrade.

**Status: Decided on 2026-11-25. Option A.**

Jellyfin adds one thing later. A media library can grow to several terabytes, which means a second drive. You have no library yet, so nothing is bought for it now. If the library grows large (see D14 and D15), revisit Option B, because a NAS can then hold both photos and media. Until then, Option A stands.

## Decision records

Status values: Decided, Open.

### D1. One box, with Pi-hole on its own address

- **Phase:** Phase 1
- **Choice:** one Proxmox server runs the services. Pi-hole gets its own fixed address.
- **Why:** one machine is cheapest and simplest to learn on.
- **Cost if wrong:** low. Pi-hole can move to a small separate device later because it has its own address.
- **Would change it:** you dislike the internet dropping when the server reboots or runs heavy photo imports.
- **Status:** Decided.

### D2. Hardware class

- **Phase:** Phase 1
- **Choice (Option A):** a ready-made mini PC (or small prebuilt) with 16 to 32 GB RAM, Ethernet, at least 4 USB ports, and either two M.2 slots or one M.2 slot plus a 2.5" SATA bay, so the system and the data can sit on separate SSDs. Pick a CPU **without an "F" suffix** if it is a desktop-class Intel chip, so it has integrated graphics for free Jellyfin hardware transcoding. With the added services, 32 GB of RAM is safer than 16 GB, so prefer a model that allows upgrading.
- **Choice (Option B):** a used tiny or micro PC is enough, because the photo drive lives in the NAS.
- **Why:** a ready-made mini PC is compact, quiet and needs no building. SSDs replace the 3.5" drive, so a drive bay is not required.
- **Cost if wrong:** high. The case, bays and RAM ceiling are fixed.
- **Status:** Decided (Option A). Check each listing against `docs/phase_1/marketplace-shopping.md`.

### D3. Storage layout

- **Phase:** Phase 1
- **Choice (Option A):** one SSD (500 GB to 1 TB) for Proxmox and the VMs, and a second SSD (2 to 4 TB) for photos and music. No mirror. Large video, if it ever comes, goes on an external drive, so a full video drive can never crowd out the photos.
- **Choice (Option B):** NVMe SSD in the server, and two mirrored 4 TB drives in the NAS.
- **Why:** photos are about 1 TB and music about 150 GB. A 4 TB data SSD leaves comfortable room. A 2 TB drive works but runs close to full once thumbnails and growth are counted. A mirror protects uptime, not data.
- **Cost if wrong:** high if you later want a mirror in Option A, because a mini PC with one data SSD cannot mirror.
- **SSD prices (December 2026, approximate):** an AI-driven flash shortage has pushed prices up, roughly $210 to $450 for 2 TB NVMe, $550 to $1,000 for 4 TB NVMe, about $330 for 4 TB SATA, and $80 to $110 for a 4 TB hard drive. Your preference is a 4 TB and a 2 TB SSD. That could cost $760 to $1,450 for the two, which strains the $1,200 ceiling. See the options in `docs/phase_2/offline-library.md` and decide against live prices.
- **Decision (2026-12-06):** one 4 TB SSD for data, plus a hard drive for backups and the cold copy. Proxmox goes on the SSD that comes with the mini PC, if it has one. The second 2 TB SSD is dropped for now. Choose SATA or NVMe by the mini PC's slots and live prices, because a 4 TB SATA SSD is much cheaper than a 4 TB NVMe.
- **Status:** Decided (Option A).

### D4. Backups

- **Phase:** Phase 1
- **Choice:** three copies: the live library, an external USB drive kept unplugged between backups, and an encrypted cloud copy. Proxmox also backs up the VMs to the external drive.
- **Why:** one drive failing, a mistake or ransomware should not lose the photos. A mirror is not a backup.
- **Cost if skipped:** very high.
- **Status:** Decided. Do not move photos off Google until the backup drive exists. Test a restore early.

### D5. DNS and Pi-hole

- **Phase:** Phase 1
- **Choice:** the eero's Custom DNS points to Pi-hole, with a public resolver as the second server.
- **Why:** it applies network-wide and needs no per-device setup, and the second server keeps the internet working when the server is off.
- **Trade-offs:** Pi-hole sees requests from the eero, so no per-device stats. Some lookups may go to the public resolver and skip blocking. Check how much in the Pi-hole query log. Test your streaming apps after the switch, because blocking can occasionally break an app. If one breaks, allowlist the domain it needs.
- **Would change it:** a second Pi-hole on a small device as the secondary, if the leaks bother you. The spare EdgeRouter X could replace the eero and give Pi-hole per-device stats (see `docs/phase_1/network-plan.md`). The spare EdgeRouter X could replace the eero and give Pi-hole per-device stats (see `docs/phase_1/network-plan.md`).
- **Status:** Decided for now. Review after a week of real use.

### D6. Network separation

- **Phase:** Phase 1
- **Choice:** one network plus the eero guest network for visitors.
- **Why:** simplest, and enough to start.
- **Cost if wrong:** medium to high if you later want smart devices isolated on their own network.
- **Would change it:** you want smart-home devices separated. Check what your eero supports before assuming it can. The spare EdgeRouter X supports VLANs, but using it means swapping the router (see `docs/phase_1/network-plan.md`). The spare EdgeRouter X supports VLANs, but using it means swapping the router (see `docs/phase_1/network-plan.md`).
- **Status:** Decided for now.

### D7. Radios

- **Phase:** Phase 1
- **Choice:** Zigbee and Z-Wave sticks in the server's USB 2.0 ports or on extension cables. The mains-powered Wave Plug US repeats the Z-Wave signal.
- **Why:** it keeps everything on one machine, and the extension cables reduce interference from USB 3 ports.
- **Cost if wrong:** medium.
- **Would change it:** the server's location has poor radio coverage of your sensors. The sticks could move to a better spot on an extension cable, or onto a separate small device.
- **Status:** Decided. Server location is **Open**.

### D8. Remote access

- **Phase:** Phase 2
- **Choice:** none for now. If remote access is added later, the preference is **Tailscale**.
- **Why none for now:** it removes most exposure risk. Immich uploads happen when phones are on home Wi-Fi.
- **Why Tailscale later:** it is a private network between your own devices, needs no port forwarding and no public web address, and reaches every service on the server (Home Assistant, Immich, Jellyfin), not only Home Assistant. Its Personal plan is free for up to six users with unlimited devices (checked December 2026). The trade-offs are an account and the app on each remote device.
- **Alternative:** Nabu Casa's Home Assistant Cloud, being renamed Home Assistant Link, is the easiest route for Home Assistant only. It is paid, and it does not cover Immich or Jellyfin.
- **Cost if wrong:** low. It is simple to add later.
- **Status:** Decided. Revisit after the system has run at home for a few weeks. Adding Tailscale reverses the "no remote-access tools" line in the security checklist, so update that then.

### D9. Source control

- **Phase:** Phase 1
- **Choice:** Forgejo on the server, with a private GitHub repo as the offsite mirror.
- **Why:** local first, with an offsite copy that does not live on the machine it describes.
- **Cost if wrong:** low.
- **Status:** Decided. The repo works on GitHub today.

### D10. Power protection

- **Phase:** Phase 1
- **Choice:** a line-interactive UPS of 600 to 850 VA, pure sine wave, with a USB data port, powering the server, eero and modem. NUT shuts the server down cleanly. With a NAS, size the UPS for both machines and check the NAS's UPS support.
- **Why:** it protects the drives from sudden power loss and keeps the network up briefly.
- **Cost if wrong:** low to medium.
- **Status:** Decided.

### D11. Displays

- **Phase:** Phase 2
- **Choice:** one touchscreen tablet for control, wired to power, and one information display (e-ink or similar).
- **Why:** different jobs suit different screens. Buy them last.
- **Notes:** protect tablet batteries by charging between about 40% and 80% with the Wave Plug. Never use the plug with an EV charger.
- **Status:** Decided. Hardware choice is **Open**.

### D12. Photos software

- **Phase:** Phase 1
- **Choice:** Immich in Docker, with the library on the data SSD (inside the server in Option A, in the NAS in Option B).
- **Why:** Immich has phone apps with auto-upload and search.
- **Notes:** the first import is the heaviest load. Import a small batch first, and do the Google Takeout import only after backups exist. Keep Immich's database on fast local storage, and check its documentation for current backup guidance, since both the library and the database need backing up.
- **Status:** Decided.

### D13. Passwords

- **Phase:** Common
- **Choice:** a password manager that is not self-hosted at first (Bitwarden, Proton Pass or KeePassXC).
- **Why:** a dead server must not lock you out of everything.
- **Status:** Decided. The product choice is **Open**.

### D14. Media server (Jellyfin)

- **Phase:** Phase 2
- **Choice:** Jellyfin in its own container or VM named `jellyfin`, local network only.
- **Why:** it is free and open source, needs no vendor account, and includes hardware transcoding at no cost. That fits the local-first goal better than Plex.
- **Facts checked in November 2026:**
  - Plex's server and local streaming are free, but hardware transcoding and remote streaming need a paid Plex Pass, and a plex.tv account is required.
  - Jellyfin has no paid tiers and no required account. Users and passwords live on your server.
  - A new lifetime Plex Pass rose to $749.99 on July 1, 2026, which is one reason for the switch.
- **Trade-offs:** Jellyfin has fewer polished apps than Plex. Your one TV is a Samsung Smart TV. Jellyfin has an official app in Samsung's Tizen store for models from 2021 or later (Tizen 6.0 or higher), though it launched in a limited set of markets first. Older Samsung TVs can sideload the app. Check your TV's model year and search the store for Jellyfin before relying on it. A small streaming device is the fallback.
- **Settings that match your goals:** forward no ports, and keep Jellyfin's automatic port mapping (UPnP) off, along with UPnP on the eero.
- **Compute:** direct play uses very little CPU. Transcoding for clients that cannot play a file is the heavy case, and an Intel integrated GPU handles it for free.
- **Library:** none yet. The plan is to grow one. See `docs/phase_2/media-library.md`.
- **Streaming services:** Netflix, Hulu, HBO Max, Prime, Disney+, YouTube, YouTube TV and Paramount stay separate. Their content is locked to their own apps and cannot go into Jellyfin.
- **Cost if wrong:** low. The library is plain files that Plex or another server can read.
- **Status:** Decided on 2026-11-25. Plex is no longer in the plan.

### D15. Media storage and backup tiers

- **Phase:** Phase 2
- **Choice:** a separate media drive, bought when the library exists and sized from it, plus a three-tier backup policy.
- **Why:** media is large and mostly replaceable. Photos are irreplaceable. They should not share a disk or a backup budget.
- **Sizing (rough, check your own files):**

| Media | Typical size |
|---|---|
| 1080p movie | 4 to 15 GB |
| 4K movie | 30 to 80 GB |
| TV episode, 1080p | 0.5 to 3 GB |
| Music album, lossless | about 0.3 GB |
| Music album, MP3 | about 0.1 GB |

  Plan for the current library plus about 50% growth.
- **Drive options for Option A:** an external USB drive for video, since a mini PC has no spare bay. External drives can sleep or disconnect, which is tolerable for replaceable video and not for photos. A large video library is the main reason to revisit Option B.
- **Backup tiers:**
  - Tier 1, photos: three copies (live, external drive, encrypted cloud).
  - Tier 2, system and configs: Jellyfin database and VM backups on the external drive, configs in git. Purchased music (about 150 GB) also goes on the external drive, because it is small and costs money to replace.
  - Tier 3, media: no cloud copy. Keep the original discs or purchase records. Copy to the external drive only if there is space.
- **Budget impact:** deferred. When you add a media drive it costs roughly $90 to $250 depending on size, which takes Option A to about $770 to $1,385. The top end passes the $1,200 ceiling, so size the drive to what you actually own.
- **Status:** Deferred. No library exists yet. Buy the drive when one does.

### D16. Music first

- **Phase:** Phase 2
- **Choice:** start Jellyfin with your music, about 150 GB, stored in its own folder on the data SSD.
- **Why:** music is small, so it needs no media drive. Spotify content is locked to its app and cannot be moved, so this covers only music you bought as plain files or ripped from discs you own.
- **Storage:** photos (about 1 TB) plus thumbnails plus music (about 150 GB) is roughly 1.5 TB. A 4 TB data SSD is comfortable. A 2 TB drive works but stays near full.
- **Backups:** include the music in the external drive backup. It cannot be re-downloaded without paying again. A cloud copy of it is cheap if you decide to add one.
- **Access:** no remote access, so music plays on the home network. Most Jellyfin music apps can download albums to your phone while you are on home Wi-Fi.
- **Needs:** clean tags and a folder layout of `Artist / Album / 01 - Track`. See `docs/phase_2/media-library.md`.
- **Status:** Decided on 2026-12-04.

### D17. Offline library (Wikipedia and maps)

- **Phase:** Phase 2
- **Choice:** Kiwix serving English Wikipedia with pictures (about 127 GB), plus offline maps for the United States and Canada, and the whole world if affordable. A cold copy goes on an external hard drive.
- **Why:** it works with no internet and costs little space. Both are replaceable, so they sit below photos and music in backup priority.
- **Where:** a small container named `kiwix` on the server, with the files on the data SSD in `offline/` folders.
- **Cold storage:** use a hard drive, not an unpowered SSD. With one hard drive, it is both the backup drive and the cold copy, kept unplugged between uses. A second hard drive ($80 to $110) adds redundancy later. Keep a SHA-256 manifest in git, check the drive every 6 to 12 months, keep two copies, and replace drives about every 5 years.
- **Details:** see `docs/phase_2/offline-library.md`.
- **Cost if wrong:** low. Everything can be downloaded again.
- **Status:** Decided to do it. Drive sizes are open (see D3).

### D18. Smart mirror

- **Phase:** Phase 2
- **Choice:** MagicMirror² in a container named `magicmirror` on the server, with a Raspberry Pi behind the mirror running a fullscreen browser pointed at it. The data comes from the web (calendar, weather, news), not from sensors.
- **Why:** the server fetches and holds the settings and secrets in one place, and a cheap Pi is easy to swap.
- **Trade-offs:** the mirror is blank if the server is off, and the web data needs internet. MagicMirror has been community-led since 2024.
- **Hardware:** none owned yet. See `docs/phase_2/smart-mirror.md` and `docs/phase_2/smart-mirror-shopping-list.md`.
- **Budget:** extra to the $1,200 ceiling, roughly $135 to $510, with only the Pi prices checked.
- **Open:** portrait or landscape (probably portrait), the wall spot, and whether to reuse a thrift store frame. All depend on the move.
- **Cost if wrong:** low. It is a separate project with a cheap client.
- **Status:** Decided to do it, after the core system runs.

### D19. Water leak sensors (Govee)

- **Phase:** Phase 2
- **Choice:** reserve space for Govee water leak sensors. Models, count and placement are not known yet.
- **Facts:** Govee leak sensors talk to a Wi-Fi gateway that sends app alerts through Govee's cloud. The H5054 is a 433 MHz radio-only sensor that reaches the cloud through the gateway. Routes into Home Assistant: a community cloud integration, a local rtl_433 radio dongle with MQTT, the official Govee Bluetooth integration (check its supported list), or Zigbee and Z-Wave leak sensors instead.
- **Design rule:** leak sensors are safety devices. Keep the gateway's own alerts as one layer and Home Assistant as a second layer, and add a local audible alarm.
- **Local-first note:** the gateway depends on Govee's cloud. The rtl_433 route and Zigbee or Z-Wave sensors are the local options.
- **Details:** see `docs/phase_2/water-sensors.md`.
- **Cost if wrong:** low to medium. Sensors are cheap, but a missed leak is not.
- **Status:** Open. Identify the models and choose the route.

### D20. Christmas tree and exterior lights automation

- **Phase:** Phase 3
- **Choice:** switch the tree's existing lights with a smart plug controlled by Home Assistant. Start with a Z-Wave or Zigbee plug, possibly the Wave Plug US you already own. WLED lights or ready-made smart lights are later options.
- **Why:** it keeps the tree dumb, uses the stick and Home Assistant you already plan to have, and stays local.
- **Checks first:** total watts against the plug rating, and whether a pre-lit tree's controller restarts by itself when power returns.
- **Safety:** schedule an off-time, keep the plug visible, and do not rely on a schedule for a real tree's watering.
- **Exterior lights:** strings of outdoor lights need outdoor-rated plugs (IP65 or better), GFCI outlets, a check of the plug's rated temperature range against winter lows, and a load check. Your indoor Wave Plug US must not be used outdoors. Choose the hardware after the move. Your current setup is one roofline set in series on one non-smart plug.
- **Details:** see `docs/phase_3/christmas-tree.md` and `docs/phase_3/exterior-lights.md`.
- **Cost if wrong:** low. It is a plug and two automations.
- **Status:** Decided to do it, later. A basic outlet timer covers this season.

### D21. Alerts and monitoring

- **Phase:** Phase 1
- **Choice:** Uptime Kuma (container `uptimekuma`) checks the services and the internet. Alerts go through more than one path (the Home Assistant app, email, and optionally a self-hosted ntfy container). SMART, temperature and UPS events are routed to the same paths.
- **Why:** the server is a single point of failure, and a failing drive or backup should not be a surprise.
- **Limit:** monitoring on the server cannot report that the server itself is off. Phone push notifications are not fully local.
- **Details:** `docs/phase_1/operations.md` (sections 1, 2 and 4).
- **Status:** Decided 2026-12-11. Alert paths are open.

### D22. Hardening baseline

- **Phase:** Phase 1
- **Choice:** two-factor on the Proxmox web page, SSH keys with password login off, a non-root admin user, the Proxmox firewall, and automatic security updates for the guests.
- **Why:** no outside access covers the internet. This covers a bad device or someone on your Wi-Fi.
- **Details:** `docs/phase_1/operations.md` (section 3).
- **Status:** Decided 2026-12-11.

### D23. Backup operations and config export

- **Phase:** Phase 1
- **Choice:** scheduled backups with retention, verification, failure alerts, a quarterly restore test and a printed recovery kit. A nightly export of non-secret configs into the repo.
- **Risk:** secrets leaking into git, so export only what is safe and review the diff.
- **Details:** `docs/phase_1/operations.md` (sections 5 and 6).
- **Status:** Decided 2026-12-11.

### D24. File share and PC backup

- **Phase:** Phase 1
- **Choice:** a Samba container (`fileshare`) for a network folder, plus automatic backup of the Windows PC. It is also the scanner target for the document archive.
- **Details:** `docs/phase_1/operations.md` (section 7).
- **Status:** Decided 2026-12-11.

### D25. Local names and a household start page

- **Phase:** Phase 1
- **Choice:** Pi-hole local DNS names under `home.arpa`, and a start page (`homepage`) with links to every service.
- **Details:** `docs/phase_1/operations.md` (section 8).
- **Status:** Decided 2026-12-11.

### D26. Home Assistant basics pack

- **Phase:** Phase 1
- **Choice:** phone presence, low-battery alerts, an energy dashboard from the Wave Plug's metering, and two scenes. Pick the Zigbee channel (15, 20 or 25) before pairing, because changing it later means re-pairing.
- **Details:** `docs/phase_1/operations.md` (section 9) and `docs/phase_2/network-performance.md`.
- **Status:** Decided 2026-12-11.

### D27. Immich family setup

- **Phase:** Phase 1
- **Choice:** an account per person, sharing, Wi-Fi-only uploads, and a deletion rule agreed first.
- **Details:** `docs/phase_1/operations.md` (section 10).
- **Status:** Decided 2026-12-11.

### D28. Document archive (Paperless-ngx)

- **Phase:** Phase 2
- **Choice:** Paperless-ngx in a container (`paperless`), fed from a scanner or a phone scanning app, with its own exporter included in the backups.
- **Note:** treat the documents like photos for backups.
- **Details:** `docs/phase_2/extra-services.md` (section 1).
- **Status:** Decided 2026-12-11.

### D29. Energy monitoring

- **Phase:** Phase 2
- **Choice:** a clamp-on panel monitor feeding Home Assistant's energy dashboard, possibly including the EV charging circuit. Installed by an electrician after the move.
- **Note:** sources disagree on whether some monitors are local or cloud, so check before buying.
- **Details:** `docs/phase_2/extra-services.md` (section 2).
- **Status:** Decided 2026-12-11. Hardware is open.

### D30. Home safety alerts

- **Phase:** Phase 2
- **Choice:** freeze, open-door and reporting-alarm alerts in Home Assistant. Home Assistant only listens, and certified standalone alarms stay.
- **Details:** `docs/phase_2/extra-services.md` (section 3).
- **Status:** Decided 2026-12-11.

### D31. Local HTTPS names

- **Phase:** Phase 2
- **Choice:** a reverse proxy (`proxy`) with DNS-based certificates and a domain you own, so each service has an `https://` address at home, with no ports opened.
- **Details:** `docs/phase_2/extra-services.md` (section 4).
- **Status:** Decided 2026-12-11. Do it late, after the basics are stable.

### D32. Reading and listening library

- **Phase:** Phase 2
- **Choice:** Audiobookshelf (`audiobookshelf`) for audiobooks and podcasts, and Kavita or Calibre-Web for ebooks, for DRM-free files only.
- **Details:** `docs/phase_2/extra-services.md` (section 5).
- **Status:** Decided 2026-12-11.

### D33. Household apps and wiki

- **Phase:** Phase 2
- **Choice:** Mealie (`mealie`), Homebox (`homebox`) and a household wiki such as BookStack (`wiki`). Pick one master copy of the household guide.
- **Details:** `docs/phase_2/extra-services.md` (sections 6 and 7).
- **Status:** Decided 2026-12-11.

### D34. Private calendar and contacts

- **Phase:** Phase 2
- **Choice:** a small server such as Radicale (`radicale`). Away-from-home sync needs remote access, so it works best after Tailscale.
- **Details:** `docs/phase_2/extra-services.md` (section 8).
- **Status:** Decided 2026-12-11. Do it after remote access.

### D35. Network and Wi-Fi performance

- **Phase:** Phase 2, with the baseline in Phase 1
- **Choice:** measure a wired and Wi-Fi baseline, find the bottleneck, tune placement, backhaul, cabling and channels, pick the Zigbee channel before pairing, and re-test every quarter. An optional `iperf3` and Speedtest Tracker container logs results.
- **Note:** the eero chooses Wi-Fi channels automatically, so you may not be able to set them.
- **Details:** `docs/phase_2/network-performance.md`.
- **Status:** Decided 2026-12-11. Redo after the move.

### D36. Sensor plan

- **Phase:** Common
- **Choice:** a per-room template of sensor and plug counts, filled in from the new floor plan after the move. A typical three-bedroom, two-bath home with a basement and garage works out to about 9 temperature sensors, 8 door contacts, 5 motion sensors, 9 leak sensors and 10 plugs, before subtracting what you own.
- **Details:** `docs/common/sensor-plan.md`.
- **Status:** Open. Waiting on the floor plan.

### D37. Parked ideas, now phase 4

- **Phase:** Phase 4
- **Choice:** local camera recording (Frigate) and a local voice assistant were left out of phase 2. They are now phase 4 big lifts (D53 and D58).
- **Status:** Included in phase 4 on 2026-12-26.

### D38. Live info dashboard

- **Phase:** Phase 3
- **Choice:** a parameters file in the repo lists teams, topics, feeds and keywords. Home Assistant (TeamTracker, a community integration using ESPN's unofficial scoreboard endpoints) and a feed reader container (`freshrss`) collect the data. The smart mirror, the information display or a tablet shows it.
- **Risks:** unofficial endpoints can break, and too many feeds make an unreadable screen.
- **Rules:** prefer RSS and official APIs, respect each source's terms and rate limits, and keep keys out of git.
- **Details:** `docs/phase_3/info-dashboard.md`.
- **Status:** Decided to do it, later. Interests and the display are open.

### D39. Soil moisture and garden sensors

- **Phase:** Phase 3
- **Choice:** capacitive soil sensors for indoor and outdoor plants, reporting to Home Assistant. Options are Zigbee sensors, Ecowitt sensors with a gateway, Bluetooth Mi Flora sensors and ESPHome builds.
- **Facts:** soil sensors are indicative, not precise, and readings vary widely between brands and soils, so calibrate. Few Zigbee sensors are rated for outdoors.
- **Rules:** require a reading to stay low for a while before alerting, and add a failsafe to any automatic watering.
- **Details:** `docs/phase_3/garden-sensors.md`.
- **Status:** Decided to do it, later. Hold purchases until after the move.

### D40. Lighting scenes and routines

- **Phase:** Phase 3
- **Choice:** scenes (movie, reading, goodnight), a sunrise wake-up and motion path lights, using local Zigbee or Z-Wave bulbs and switches.
- **Watch out:** bulbs behind ordinary wall switches stop working when the switch is off.
- **Details:** `docs/phase_3/fun-projects.md` (project 1)
- **Status:** Included 2026-12-26.

### D41. Appliance cycle alerts

- **Phase:** Phase 3
- **Choice:** a phone alert when the washer, dryer or dishwasher finishes.
- **Rule:** a metering plug only suits 120 V appliances within its limit. Use a clamp-on energy monitor or a vibration sensor for big or 240 V appliances.
- **Details:** `docs/phase_3/fun-projects.md` (project 2)
- **Status:** Included 2026-12-26.

### D42. Movie night scene

- **Phase:** Phase 3
- **Choice:** one button that dims the lights and turns on the Samsung TV.
- **Watch out:** TV power-on support depends on the model, and Samsung TVs can drop off the network in standby.
- **Details:** `docs/phase_3/fun-projects.md` (project 3)
- **Status:** Included 2026-12-26.

### D43. Family photo frame from Immich

- **Phase:** Phase 3
- **Choice:** ImmichFrame or Immich Kiosk on a Pi and a display.
- **Rule:** use a dedicated limited Immich account for the frame, because it holds an API key.
- **Details:** `docs/phase_3/fun-projects.md` (project 4)
- **Status:** Included 2026-12-26.

### D44. Multi-room music

- **Phase:** Phase 3
- **Choice:** Music Assistant (`musicassistant`) bringing Spotify and your own music into one library, played on several speakers.
- **Watch out:** updates have occasionally broken Spotify sign-in.
- **Details:** `docs/phase_3/fun-projects.md` (project 5)
- **Status:** Included 2026-12-26.

### D45. Climate comfort automations

- **Phase:** Phase 3
- **Choice:** humidity-driven bathroom fan, fans that follow temperature, and a window-open pause, after the move.
- **Watch out:** do not automate heating or cooling equipment you do not understand.
- **Details:** `docs/phase_3/fun-projects.md` (project 6)
- **Status:** Included 2026-12-26.

### D46. Air quality and weather station

- **Phase:** Phase 3
- **Choice:** indoor air quality and an outdoor weather station, possibly sharing an Ecowitt gateway with the soil sensors.
- **Details:** `docs/phase_3/fun-projects.md` (project 7)
- **Status:** Included 2026-12-26.

### D47. Guest mode

- **Phase:** Phase 3
- **Choice:** a dashboard QR code for the guest Wi-Fi and a visitors scene.
- **Details:** `docs/phase_3/fun-projects.md` (project 8)
- **Status:** Included 2026-12-26.

### D48. Window coverings

- **Phase:** Phase 3
- **Choice:** motorized blinds on Zigbee or Z-Wave, after the move.
- **Details:** `docs/phase_3/fun-projects.md` (project 9)
- **Status:** Included 2026-12-26. Hold until after the move.

### D49. Local game server

- **Phase:** Phase 3
- **Choice:** a household game server (`minecraft`) with a memory limit, only with spare capacity.
- **Details:** `docs/phase_3/fun-projects.md` (project 10)
- **Status:** Included 2026-12-26. Low priority.

### D50. Now playing display

- **Phase:** Phase 3
- **Choice:** a screen outside the office showing the current song, the last ten songs and a short "today's vibe" line. A local `nowplaying` service gathers plays from Spotify, Jellyfin, Music Assistant and the record player recognizer, and serves a web page to a Pi or tablet.
- **Facts:** Spotify closed its audio features and analysis endpoints to new apps in November 2024, so the vibe line is built from tags, with optional local analysis of owned files or a language model.
- **Privacy:** add a private mode, keep history local, and keep keys out of git.
- **Details:** `docs/phase_3/now-playing-display.md`
- **Status:** Included 2026-12-26. History option, vibe method and display are open.

### D51. Record player recognition

- **Phase:** Phase 3
- **Choice:** identify records on the dumb record player and publish the track to Home Assistant, so the display can show it.
- **Facts:** no recognizer is fully local. Fingerprints are computed locally and matched against online databases (Shazam, ACRCloud or AcoustID). Options include the Vinyl Listener Home Assistant app, Spindle, a Music Assistant provider, and an album-first approach with local fingerprints. NFC tags on sleeves are a fully local fallback.
- **Hardware:** a line feed with a phono preamp and a USB audio adapter beats a microphone.
- **Details:** `docs/phase_3/vinyl-recognition.md`
- **Status:** Included 2026-12-26. Record player model and the option are open.

### D52. Offsite backup and redundancy

- **Phase:** Phase 4
- **Choice:** a second small machine for backups and a secondary Pi-hole, plus an encrypted offsite copy of irreplaceable data.
- **Why:** the data SSD has no mirror.
- **Details:** `docs/phase_4/big-lifts.md` (lift 1)
- **Status:** Included 2026-12-26. To be subdivided.

### D53. Local camera recording (Frigate)

- **Phase:** Phase 4
- **Choice:** Frigate in its own VM on hardware with video decoding, with PoE cameras. Parked earlier as P2-2.
- **Depends on:** structured wiring (D56), ideally the network rebuild (D55).
- **Details:** `docs/phase_4/big-lifts.md` (lift 2)
- **Status:** Included 2026-12-26. To be subdivided.

### D54. Smart EV charging and energy management

- **Phase:** Phase 4
- **Choice:** a Level 2 charger with local control and energy reporting, installed by an electrician. Choose one scheduler.
- **Details:** `docs/phase_4/big-lifts.md` (lift 3)
- **Status:** Included 2026-12-26. After the move.

### D55. Network rebuild

- **Phase:** Phase 4
- **Choice:** your own router and access points, VLANs and wired backhaul, using the spare Ubiquiti gear as a start.
- **Details:** `docs/phase_4/big-lifts.md` (lift 4)
- **Status:** Included 2026-12-26. After the core system is stable and the move.

### D56. Structured wiring

- **Phase:** Phase 4
- **Choice:** Ethernet runs, a patch panel, a PoE switch and a small cabinet.
- **Details:** `docs/phase_4/big-lifts.md` (lift 5)
- **Status:** Included 2026-12-26. Early in a new home.

### D57. Entry and access

- **Phase:** Phase 4
- **Choice:** a smart lock, a video doorbell and a garage controller with local control where possible.
- **Details:** `docs/phase_4/big-lifts.md` (lift 6)
- **Status:** Included 2026-12-26.

### D58. Local voice assistant

- **Phase:** Phase 4
- **Choice:** Home Assistant Assist with local speech services and a speaker. Parked earlier as P2-3.
- **Details:** `docs/phase_4/big-lifts.md` (lift 7)
- **Status:** Included 2026-12-26.

### D59. Power resilience

- **Phase:** Phase 4
- **Choice:** a larger or online UPS, outage alerts and a plan for backup power.
- **Rule:** never connect a generator without a proper transfer switch.
- **Details:** `docs/phase_4/big-lifts.md` (lift 8)
- **Status:** Included 2026-12-26.

### D60. NAS and storage expansion

- **Phase:** Phase 4
- **Choice:** a separate NAS with mirrored drives, if data outgrows the data SSD (Option B revisited).
- **Details:** `docs/phase_4/big-lifts.md` (lift 9)
- **Status:** Included 2026-12-26. Only when needed.

### D61. Local AI services

- **Phase:** Phase 4
- **Choice:** a local language model for Assist, document tagging or search, on dedicated hardware.
- **Details:** `docs/phase_4/big-lifts.md` (lift 10)
- **Status:** Included 2026-12-26. Needs hardware you do not have.

## Failure walkthrough

For each scenario: the planned answer, what you need to build so the answer is true, and a box to tick once you have proved it. You do not have these answers yet. This table is how you get them.

| Scenario | Planned answer | What to build so it is true | Proved |
|---|---|---|---|
| Server off or rebooting | The internet keeps working through the public second DNS. Home Assistant, Immich and Forgejo are unavailable until it boots. Phone photo uploads wait | Set the second DNS server in the eero. Set the BIOS to power on after power loss | [ ] |
| Power cut | The UPS holds the server, eero and modem, then NUT shuts the server down cleanly. The server powers back on when power returns | Buy a UPS with a USB data port. Set up NUT. Set the BIOS power setting | [ ] |
| Data SSD fails | The live library is gone. Immich is empty until you restore | Keep the external backup drive current. Keep the cloud copy. Write the restore steps below | [ ] |
| Boot SSD fails | Proxmox and all VMs are gone, but the photos are safe on the other drive | Schedule Proxmox VM backups to the external drive. Keep the install notes in git | [ ] |
| Server dies completely | Everything stops. You rebuild on replacement hardware | Keep VM backups on the external drive, the repo on GitHub, and the radio sticks and data SSD safe | [ ] |
| eero reboots | A short outage, then it recovers on its own. Reserved addresses persist | Reserve addresses in the eero app and test one reboot | [ ] |
| Internet is down | The home network and local services keep working. The GitHub mirror lags | Nothing to build | [ ] |
| Zigbee or Z-Wave stick fails | Devices on that radio go offline until the stick is replaced and its data restored | Download a backup of each radio network after pairing, and store it with the other backups | [ ] |
| Accidental deletion or ransomware | Live data can be damaged. The unplugged external drive and the cloud copy are safe | Keep the external drive unplugged between backups. Use cloud versioning if offered | [ ] |
| Forgejo down | The main repo is unavailable. The GitHub mirror still has it | Set up the push mirror and check it | [ ] |
| Tablet battery swells | A fire risk | Charge limits through the plug. Replace swollen batteries immediately | [ ] |
| Media drive fails | Movies, shows and music on it are gone. Photos are safe | Keep original discs or purchase records. Back up the Jellyfin database in the VM backups | [ ] |
| Jellyfin VM breaks | Jellyfin is down. The media files are untouched | Restore the Jellyfin VM from its Proxmox backup. The library rescans | [ ] |
| Internet down while watching | Local playback should keep working, because Jellyfin has no cloud sign-in. Metadata for newly added items will not download until the internet returns | Test it as a drill | [ ] |
| Heavy transcode during a photo import | The server slows down for everything | Schedule imports for off-hours. Prefer direct play | [ ] |
| Cold drive deteriorates or is lost | The offline copy is damaged | Re-download it, because it is replaceable. Check checksums every 6 to 12 months and keep a second copy | [ ] |
| Server off while the mirror is on | The mirror goes blank or shows an error | Wait for the server. The mirror recovers when it returns | [ ] |
| Internet down | Mirror calendar, weather and news stop updating and the clock keeps running | Wait for the internet | [ ] |
| Govee gateway offline | Leak alerts to the app stop, and Home Assistant may stop seeing wet or dry changes (depends on the route) | Keep sensors on a gateway with its own alerts, test monthly, add a local audible alarm | [ ] |
| Leak sensor battery dies | The sensor stops reporting. A leak may go unnoticed | Record the battery type and date, check every few months, test with a wet finger | [ ] |
| Outdoor plug fails in the cold or a GFCI trips | The exterior lights go out or stay on | Choose a plug rated for your winter lows, keep covers on, and know where the GFCI reset is | [ ] |
| Tree plug or Home Assistant fails | The tree stays on or off at the wrong time | Know where the plug is, and keep the off-time automation. A real tree still needs daily watering | [ ] |
| An info dashboard source breaks | A score or feed goes blank or stale | Check the source, keep a fallback feed, and expect unofficial endpoints to change | [ ] |
| A soil sensor reads wrong or dies | A plant gets overwatered or dies | Calibrate, require a low reading to persist, set low-battery alerts, and protect outdoor sensors in winter | [ ] |
| Alert path fails | An alert never reaches you | Use two paths for important alerts, and send a test down every path | [ ] |
| A backup fails silently | You find out when you need it | Verification and a failure alert, plus a quarterly restore test | [ ] |
| A config export leaks a secret | A password or key reaches git | Review the diff, keep `secrets.yaml` ignored, and rotate anything that leaked | [ ] |
| Wi-Fi or internet slower than the plan | Streams buffer and pages crawl | Baseline test, find the bottleneck, fix placement, backhaul or cabling | [ ] |
| A new service uses too much memory | Other containers slow or stop | Check memory after each service, and plan 32 GB of RAM | [ ] |
| Now playing source goes offline | The screen shows an old song or the idle state | Show a clear idle state, keep history local, and test each source failing | [ ] |
| Record recognition misses or is wrong | The wrong song, or no song, appears | Expect misses, show an unknown record state, add a manual override and NFC tags | [ ] |
| An offsite backup fails or cannot be restored | You find out when you need it | Test a restore from each copy, and alert on failures | [ ] |
| Camera storage fills | Recording stops or the oldest footage is lost | Size the video drive from the camera count, and alert before it fills | [ ] |
| A big lift cuts the internet or power | The household loses service | Tell the household, do it when nobody is online, and keep a rollback plan | [ ] |
| A streaming app breaks after the Pi-hole switch | Netflix, Hulu or another app stops loading | Allowlist the blocked domain in Pi-hole, or turn Custom DNS off in the eero app to go back | [ ] |

### What changes with a NAS (Option B)

| Scenario | Planned answer |
|---|---|
| Server dies | Photos are untouched on the NAS. Rebuild the server and reconnect |
| NAS drive fails | The mirror keeps running. Replace the drive and let it rebuild |
| NAS dies | Photos are on the other drive or the backups. Restore to a new NAS |
| Server experiment goes wrong | The NAS is separate, so photos are not at risk |
| NAS off | Immich is unavailable. Home Assistant and Pi-hole on the server are unaffected |

## Recovery runbooks

Short procedures to write the real details into once the system exists. The aim is that you can follow them calmly under stress.

### Server is off, and the family has no internet

1. Check that the server is plugged in and powered. If the power was out, wait five minutes for it to boot.
2. If the internet is still down, check the eero and the modem.
3. If the server will not start, it is safe to turn off the eero's Custom DNS to return to the provider's DNS.

### Data SSD fails

1. Stop using Immich. Do not write anything new to a failing drive.
2. Replace the drive.
3. Restore the library from the external backup drive, then the database.
4. Check a sample of photos, then re-sync phones.
5. If the external drive is also gone, restore from the cloud copy.

### Boot SSD fails

1. Replace the SSD and reinstall Proxmox using the notes in git.
2. Reconnect the data SSD and the external backup drive.
3. Restore each VM from its Proxmox backup, starting with Pi-hole and Home Assistant.
4. Move the radio sticks back in and confirm the devices reconnect.

### Server dies completely

1. Put the data SSD, external drive and radio sticks in a replacement machine.
2. Install Proxmox and restore the VMs from the external drive.
3. Clone the repo from GitHub to get the configs and notes.
4. Re-pair any devices that did not come back, using the radio backups first.

### A radio stick fails

1. Replace it with the same type and region (a US Z-Wave stick for the Wave Plug).
2. Restore the saved backup of that radio's network through the Home Assistant integration. Check the integration's documentation for the exact steps.
3. If there is no backup, re-pair the devices.

### Accidental deletion or ransomware

1. Disconnect the server from the network.
2. Do not plug in the external backup drive until you know the system is clean.
3. Rebuild from known-good backups.

## Drills

Do these before trusting the system with the only copy of anything.

| Drill | How | Pass | When |
|---|---|---|---|
| Restore a VM | Restore a Proxmox backup to a test VM | It boots and works | Before real use |
| Restore sample photos | Restore a small set from the external drive | Files open and match | Before moving photos |
| Power test | Unplug the UPS from the wall | The server stays on, then shuts down cleanly if it runs low | After the UPS is set up |
| Reboot the eero | Restart it from the app | Reserved addresses are unchanged | After reserving addresses |
| DNS fallback | Turn off Pi-hole briefly | Browsing keeps working | After Pi-hole is set up |
| Fresh clone | Clone the GitHub repo into a new folder | All files are present | Now |
| Radio backups | Download the Zigbee and Z-Wave network backups | Files saved with the backups | After pairing |
| Jellyfin direct play | Play a video to your TV from the server | It plays without transcoding | After Jellyfin is set up |
| Jellyfin offline | Turn the internet off at the modem and play a local file | Playback works | After Jellyfin is set up |
| Streaming apps | After switching DNS, open each streaming app on the TV | Each one loads and plays | After Pi-hole is set up |
| Offline library check | Plug in the cold drive and compare checksums with the manifest | Every file matches | Every 6 to 12 months |
| Leak sensor test | Touch the sensor contacts with a wet finger | The alert reaches you, with the server off too | Monthly, after setup |
| Alert test | Send a test alert down every path | Each one arrives | After setup, and every quarter |
| Offsite restore test | Restore a folder from the offsite copy | Files open and match | After setup, and every year |
| Network baseline | Run wired, Wi-Fi and iperf3 tests | Wired is near the plan speed, and Wi-Fi meets your targets | After the move, and every quarter |

Repeat the restore drills about every three months.

## Open decisions

- [x] Photo storage: Option A (one box), decided 2026-11-25.
- [ ] Server location: near the eero, with airflow, and usable radio coverage of the sensors.
- [ ] Information display hardware (e-ink, ESP32 panel or tablet).
- [ ] Password manager product.
- [ ] Whether to buy the eero instead of renting. Compare the monthly fee against the purchase price.
- [ ] How to back up the Zigbee and Z-Wave networks. Check the Home Assistant documentation for each.
- [ ] Whether to add a mirrored second drive later (Option A needs a case with two bays).
- [ ] Music: about 150 GB. Check tags and folder layout before importing.
- [ ] Video: none yet. If it grows, it decides an external drive, and a large library may reopen Option B.
- [x] Media server: Jellyfin, chosen 2026-11-25. Plex is out of the plan.
- [x] Remote access: none for now. If added later, Tailscale (your preference, noted 2026-12-04).
- [x] SSD plan: one 4 TB SSD plus a hard drive, decided 2026-12-06. Pick SATA or NVMe by the mini PC's slots and live prices.
- [ ] Moving soon, location unknown: hold location-dependent decisions (see `docs/common/moving-plan.md`).
- [ ] Spare Ubiquiti gear: identify the access point model and the injector voltage, then decide whether to use it in phase 2.
- [ ] Smart mirror: wall spot, size, orientation, display (reuse or buy) and mirror material (see `docs/phase_2/smart-mirror.md`).
- [ ] Govee water sensors: identify the models and choose the Home Assistant route (see `docs/phase_2/water-sensors.md`).
- [ ] Sensor plan: fill in the per-room worksheet from the floor plan (see `docs/common/sensor-plan.md`).
- [ ] RAM: confirm 32 GB or an upgradable mini PC for the added services.
- [ ] Alert paths: decide the routes for each alert type (see `docs/phase_1/operations.md`).
- [ ] Energy monitor model and electrician, after the move.
- [ ] Domain name for local HTTPS, if you go ahead.
- [ ] Christmas tree (phase 3): check the tree's lights and controller, then choose a plug or WLED.
- [ ] Exterior lights (phase 3): list the strings, check outlets and the winter low against each plug's rated range, then choose the plug type after the move.
- [ ] Info dashboard (phase 3): list your interests, and choose the display.
- [ ] Garden sensors (phase 3): list the plants and zones, and choose a sensor type after the move.
- [x] Phase 3 and phase 4 ideas: all included on 2026-12-26 (D40 to D61).
- [ ] Now playing display: the history option (local or Last.fm), the vibe method and the display hardware.
- [ ] Record player: the model, whether it has a phono preamp, and the recognition option.
- [ ] Phase 4: the order and budget for each big lift.
- [ ] Confirm the mini PC's slots (2.5" SATA bay or a second M.2) and whether it includes a system SSD.
- [ ] Map sizes for the United States, Canada and the world, once downloaded.
- [ ] Samsung TV model year, and whether the Jellyfin app is available for it (sideload or a streaming device if not).
- [ ] Where the media drive goes (second internal drive or external).

## Before you buy anything

- [x] A or B is decided: Option A
- [ ] Every listing is checked against D2 and `docs/phase_1/marketplace-shopping.md`
- [ ] The router check in `docs/phase_1/network-plan.md` is complete
- [ ] The backup drive and UPS are in the budget, not an afterthought
- [ ] The media drive is deferred until a library exists, and its cost is kept in reserve
- [ ] You have read the failure walkthrough and know what you still need to build
