# Moving plan

Last updated: 2026-12-23

You are moving soon, and you do not know where yet. This sorts the homelab work into what you can do now, what to hold until you know the new place, and how to move the system without losing data.

## What you can do now

These do not depend on location:

- [ ] Password manager, GitHub two-factor and the SSH key
- [ ] Photograph the sensor labels into the password manager
- [ ] Check and tag the music (about 150 GB), and arrange it as `Artist / Album / Track`
- [ ] Clean up the photo library (delete junk and duplicates), but do not start the move to Immich
- [ ] Read the Home Assistant study guide
- [ ] Identify the Ubiquiti gear (access point model, injector voltage)
- [ ] Find the Samsung TV model year
- [ ] Keep committing the docs to git

## What to hold until the new place

These depend on the address, the wall or the network:

- Router and eero details, the subnet, the DHCP range and every reserved address. They will probably change.
- The eero rental decision. The rented gear may go back to the provider.
- The ISP, and whether your owned modem works with it.
- The smart mirror: the wall spot, size, orientation and frame.
- Where the server sits, and the UPS placement.
- Marketplace alerts, because listings are local. Set them after the move, around the new location.
- Pairing and placing the sensors. The Zigbee and Z-Wave layout depends on the floor plan.
- Wi-Fi tuning, the network baseline test and the sensor counts per room. They depend on the new floor plan and the new router.
- Phase 3 and phase 4 items that depend on the home: lighting and window coverings, climate automations, the display and record player spots, structured wiring, cameras, entry and access, the EV charger, panel work and the network rebuild.
- Garden and plant sensors, which depend on the plants and the garden at the new place.
- The Govee water sensors and their gateway. They need the new Wi-Fi, and the placement depends on where the water heater, washer and sinks are.

## Buying before or after the move

- **After is simpler.** You will know the layout and the network, and you will not carry fragile gear.
- **Prices:** SSD and Raspberry Pi prices are high in 2026 and may stay high into 2027, so waiting may cost more. Watch prices, but do not rush.
- **Rule:** buy low-risk items now if you find a good deal. Hold the mini PC, drives, UPS and mirror parts until you know where they will live.

## Before the move

- [ ] Do not be mid-migration. Finish or pause any photo import
- [ ] Back up everything to the external drive, and check that the backup restores
- [ ] Commit the latest configs to git and push to GitHub
- [ ] Record the current settings (addresses, device names, how the radios were paired)
- [ ] Download backups of the Zigbee and Z-Wave networks if the system is running
- [ ] Shut down the server cleanly from Proxmox, then power off the UPS
- [ ] Return the eero to the provider if it is rented and you will not keep it
- [ ] Note the Govee gateway and sensor models, and remove the batteries from loose sensors if you pack them

## Packing

- Carry the backup drive and any drive holding your only copy of the photos yourself, in your own vehicle. Do not leave them with movers.
- Keep the data SSD and system SSD in the mini PC, and pack it in a padded box. Do not ship loose drives.
- Label the cables and keep the sticks, adapters and the Wave Plug together in a bag.
- Photograph the cabling before unplugging anything.
- Keep the PoE injector and each adapter paired with its device.

## After the move

- [ ] Set up the internet first, before anything else
- [ ] Pick the router: a new eero, the provider's, or the spare EdgeRouter X (see `docs/phase_1/network-plan.md`)
- [ ] Record the new subnet and DHCP range in `docs/phase_1/network-plan.md`
- [ ] Place the server, then power it up and check Proxmox and each VM
- [ ] Update the reserved addresses in the router to match the new subnet
- [ ] Update the Pi-hole address in the router's DNS setting
- [ ] Check Home Assistant, then re-place the sensors and check each one reports
- [ ] Fill in `docs/common/sensor-plan.md` from the new floor plan
- [ ] Run the network baseline test (`docs/phase_2/network-performance.md`)
- [ ] Run the power, DNS and backup drills from `docs/common/architecture.md`

## Region check

The Wave Plug US uses the North American Z-Wave frequency (908.4 MHz). If you move outside North America, the Z-Wave stick and plug are region specific and may not work. Check before you buy anything else for Z-Wave.

## Smart mirror

Do not buy mirror parts yet. Once you know the wall, follow the order of decisions in `docs/phase_2/smart-mirror.md`: portrait or landscape and the wall spot, then a frame, then the monitor, then the mirror sheet.
