# Offline library (Wikipedia and maps)

**Phase 2.** Part of the phase 2 docs. See `docs/README.md` for the full layout.

Last updated: 2026-12-06

Plan for keeping Wikipedia and maps on your own hardware, so they work with no internet. Wikipedia and maps are replaceable, because they can be downloaded again. Your photos and purchased music are not, so they come first in the backup plan. See D17 in `docs/common/architecture.md`.

## Goal

- English Wikipedia, readable at home from a phone, PC or TV browser.
- Offline maps: the United States and Canada for certain, the whole world if it is affordable.
- A cold copy on a drive kept offline, in case the server is lost.

## Wikipedia with Kiwix

Kiwix is a free reader. ZIM files are compressed copies of websites that Kiwix opens. Download them from the official Kiwix library.

| English Wikipedia version | What it has | Size (measured September 2026, one source) |
|---|---|---|
| Introductions only (mini) | First section and infobox of each article | about 14.4 GB |
| No pictures (nopic) | Full articles, no images | about 52.7 GB |
| With pictures (maxi) | The full version | about 127 GB |

Other useful Kiwix files, with the same source's sizes:

| Content | Size |
|---|---|
| Simple English Wiktionary | about 27 MB |
| Wikivoyage, no pictures | about 272 MB |
| WikiMed, with pictures | about 2.2 GB |
| iFixit | about 3.6 GB |

Kiwix also publishes Stack Exchange sites and Project Gutenberg. Look in the library for current lists.

**Choice:** English Wikipedia with pictures (about 127 GB) on the server. Use the no-pictures version (about 53 GB) on a phone, because 127 GB is heavy for one.

## Maps

Offline maps come from OpenStreetMap data, through phone apps. CoMaps, Organic Maps and OsmAnd all work offline on Android and iOS. You download regions inside the app.

- **Required:** the United States and Canada.
- **Ideal:** the whole world.
- A single country's map can exceed 100 MB, and some are much larger. Whole-continent or world sets run to many gigabytes, so check each app's download list.
- To keep a cold copy, save the map files you download and check the app's documentation for how to load saved files back onto a phone.
- Running your own map server is possible but heavy for a beginner, so it is not in the plan.

Fill in as you download:

| Region | App | Approximate size |
|---|---|---|
| United States | | |
| Canada | | |
| Rest of the world | | |

## Where it lives

- A small container named `kiwix` on the server, with a fixed address. Kiwix's `kiwix-serve` program hosts ZIM files so other devices read them in a web browser.
- Folders on the data SSD: `offline/wikipedia` and `offline/maps`.
- Cold copy: the same folders on an external drive.
- Format any external drive as exFAT, NTFS or ext4. Do not use FAT32, because it cannot hold files over 4 GB.

## Space and drive plan

Rough total on the data drive:

| Item | Size |
|---|---|
| Photos | about 1 TB |
| Immich thumbnails and extras | a few hundred GB at most |
| Music | about 150 GB |
| English Wikipedia with pictures | about 127 GB |
| Maps | tens of GB, more for the whole world |
| **Total** | about 1.8 to 2 TB |

A 4 TB data SSD is comfortable. A 2 TB drive is too full.

**Your first preference:** a 4 TB and a 2 TB SSD, to be future proof.

**Decision (2026-12-06):** one SSD plus a hard drive. The second 2 TB SSD is dropped for now.

### Prices (December 2026, approximate, vary widely)

SSD prices jumped in 2026 because of an AI-driven flash memory shortage, and relief is not expected before 2027.

| Drive | Approximate price |
|---|---|
| 2 TB NVMe SSD | $210 to $450 |
| 4 TB NVMe SSD | $550 to $1,000 |
| 4 TB SATA SSD | about $320 to $330 |
| 1 TB NVMe SSD | roughly $100 to $240 |
| 4 TB hard drive (external or NAS) | about $80 to $110 |

### Options

| Option | Drives | Rough storage cost | Notes |
|---|---|---|---|
| A. Your preference | 4 TB NVMe plus 2 TB NVMe | $760 to $1,450 | Strains the $1,200 ceiling. The 2 TB holds Proxmox, VMs and the offline library |
| B. Cheaper SSD mix | 4 TB SATA SSD plus 1 TB NVMe for the system | about $420 to $570 | Needs a mini PC with an M.2 slot and a 2.5" SATA bay |
| C. One 2 TB drive | 2 TB NVMe only | $210 to $450 | Too full from day one. Not recommended |
| Add to any option | Cold external hard drive | $80 to $110 | Holds the offline copy. Far cheaper per terabyte than SSD |

### Decision: one SSD plus a hard drive

- **SSD:** one 4 TB SSD for photos, music and the offline library. Proxmox goes on the SSD that comes with the mini PC, if it has one. Pick SATA (about $320 to $330) or NVMe ($550 to $1,000) by the mini PC's slots and live prices.
- **Hard drive:** one 4 TB hard drive ($80 to $110), used as the backup drive and the cold copy. Keep it unplugged between backups. It holds photos, music, VM backups and the offline library, which together stay well under 4 TB.
- **Later:** a second hard drive adds redundancy for the backup itself.
- **Rough totals:** mini PC ($250 to $400) plus a 4 TB SATA SSD, a hard drive, a UPS and the radio sticks comes to about $810 to $1,095. With a 4 TB NVMe instead it rises to about $1,030 to $1,765, which can break the ceiling. Displays and a cloud backup are extra.
- **Risk:** one data SSD has no mirror, so backups matter. Run them regularly, and consider a cloud copy of photos and music.

### Recommendation

The second 2 TB SSD is poor value, because Wikipedia and maps are replaceable and fit on the 4 TB data drive. Spend on a cold external hard drive instead, which gives a real offline copy for much less. Buy for what you will use in the next two years, and decide against live prices on the day you buy. This is an open decision in `docs/common/architecture.md`.

Phase 2 services also add data, such as scanned documents, audiobooks and the feed reader. They are small next to photos, but check the data SSD's free space as they grow.

## Deterioration and cold storage

- These files are replaceable. Losing them costs time, not irreplaceable memories.
- Flash memory can lose data if left unplugged for long periods. The time depends on wear and temperature, so an unpowered SSD is a poor cold copy.
- A hard drive keeps data better unpowered, but it can still fail from mechanical wear or knocks. Treat it as a copy, not a guarantee.
- Keep two copies on different devices for anything you care about.
- Plug in and check the cold drive every 6 to 12 months.
- Store the drive somewhere cool, dry and safe from bumps.
- Replace drives about every 5 years, before they fail.

### Checksum manifest

Record a SHA-256 checksum for each file, keep the small list in git, and compare it when you plug the cold drive in.

In PowerShell, from the offline library folder:

```powershell
Get-ChildItem -Recurse -File | Get-FileHash -Algorithm SHA256 | Select-Object Hash, Path | Export-Csv manifest.csv -NoTypeInformation
```

To check later, run the same command into a new file such as `check.csv`, then compare the two:

```powershell
Compare-Object (Import-Csv manifest.csv) (Import-Csv check.csv) -Property Hash, Path
```

No output means every file matches.

## Practical issues

- **Download size and data caps.** English Wikipedia with pictures is about 127 GB. Check whether your internet plan has a monthly cap before downloading.
- **Staleness.** These are snapshots. Plan to refresh them about once a year, and keep dated file names.
- **Licenses.** Wikipedia text and OpenStreetMap data are openly licensed, so personal copies are fine.

## Checklist

- [ ] Confirm the internet plan has no data cap problem for large downloads
- [x] SSD plan decided: one 4 TB SSD plus a hard drive. Pick SATA or NVMe by the mini PC's slots and live prices
- [ ] Download English Wikipedia with pictures, and the no-pictures version for the phone
- [ ] Download US and Canada maps, then the world if affordable, and record sizes in the table
- [ ] Create the `kiwix` container and the `offline` folders
- [ ] Record checksums and commit `manifest.csv` to git
- [ ] Copy everything to the cold drive, and store it safely
- [ ] Set a yearly reminder to refresh, and a 6 to 12 month reminder to check the cold drive
