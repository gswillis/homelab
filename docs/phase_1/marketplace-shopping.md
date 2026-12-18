# Marketplace shopping guide

**Phase 1.** Part of the phase 1 docs. See `docs/README.md` for the full layout.

Target: a ready-made mini PC (used or new) to run Proxmox, with RAM and a system SSD included. Budget about $250 to $400 for the unit. The 4 TB data SSD is bought separately, because SSD prices are very high in late 2026 (see `docs/phase_2/offline-library.md`). Prices vary by region, so compare several listings.

## Search terms

- "Lenovo ThinkCentre M720q Tiny", "Lenovo ThinkCentre M920q Tiny"
- "HP EliteDesk 800 G4 Mini", "HP EliteDesk 800 G5 Mini"
- "Dell OptiPlex 7060 Micro", "Dell OptiPlex 7070 Micro"
- Generic: "Intel i5 mini PC 16GB 512GB", "Intel N100 mini PC"

These are example search terms, not a verified shortlist. Check each model's drive slots in the listing, because the slot layout differs between models.

## Check in each listing

- [ ] CPU is Intel 8th generation or newer, i5 or better (or a current N100 or similar)
- [ ] CPU has no "F" suffix on desktop-class chips (for example i5-8500, not i5-8400F), so it has integrated graphics for Jellyfin hardware transcoding
- [ ] 16 GB of RAM or more, and ideally upgradable. 32 GB is safer once the phase 2 services are added
- [ ] At least two M.2 slots, or one M.2 slot plus a 2.5" SATA bay, so the system and the data can sit on separate SSDs
- [ ] Includes a system SSD of 500 GB or more, so you only buy the 4 TB data SSD
- [ ] A free 2.5" SATA bay, so a cheaper 4 TB SATA SSD fits (otherwise you need a 4 TB NVMe, which costs far more)
- [ ] At least 4 USB ports, with a couple of them USB 2.0 if possible
- [ ] Ethernet (2.5 GbE is a bonus, not a need)
- [ ] Power adapter included
- [ ] The seller says the BIOS is not locked with an admin password
- [ ] No obvious damage, and it powers on

## Alternative: a used small-form-factor desktop

If you change your mind and want internal hard drives, a used small-form-factor (SFF) desktop has room for a 3.5" drive. Examples: "HP EliteDesk 800 G4 SFF", "HP ProDesk 400 G5 SFF", "Dell OptiPlex 7060 SFF", "Lenovo ThinkCentre M720s". Check the same list as above, plus:

- [ ] A free 3.5" bay, and room for a second drive if wanted
- [ ] A power supply big enough for two hard drives (ask for the wattage on the label)

The plan assumes a mini PC with SSDs, so this is only a fallback.

## Ask the seller

- Can you show it booting to the BIOS or desktop?
- Is the BIOS password-free?
- What is the exact model number, and can you send a photo of the label?
- Has it been used 24/7 or only lightly?

## Meeting tips

- Meet in a public place and test it before paying.
- Bring a monitor cable if you can, or ask to see it on a screen.
- Take a photo of the model label and ID for your records.
- Skip any listing that will not let you see it boot.

## Setting up alerts

Alerts are set up in your own accounts, so you do this yourself. Do it once per search.

### Facebook Marketplace

1. Open Marketplace in the app or at facebook.com/marketplace and type a search, such as `Lenovo ThinkCentre M920q Tiny`.
2. Set the filters: location radius (a distance you would drive), maximum price and condition.
3. On the results page, tap Save search (sometimes shown as a bell icon) and confirm you want notifications. On desktop, the filters are in the left sidebar.
4. In Facebook's Settings and Privacy, make sure Marketplace notifications are on.
5. Repeat for each model, plus a generic one such as `small form factor desktop i5`.

Facebook's saved-search alerts are not always immediate, so also open the app every day or two. Menu names change, so look for a bell or Save search near the top of the results.

### eBay

Search for the same models, then save the search from the results page and choose email or phone notifications.

### Tips

- Test the query first. If the results are full of things you do not want, change the search and filters before saving.
- Save misspellings as separate searches. Misspelled listings get less competition.
