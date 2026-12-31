# Network plan

**Phase 1.** Part of the phase 1 docs. See `docs/README.md` for the full layout.

Last updated: 2026-12-23

Fill in the blanks when you open the eero app. Do not guess addresses. Use the ones the app shows.

## Router facts

You are moving soon. The subnet, DHCP range, reserved addresses and the router itself will probably change. See `docs/common/moving-plan.md`, and fill this in again at the new place.

| Item | Value |
|---|---|
| Router | eero (rented from the ISP). Model: ______ |
| Modem | Owned. Connects to the eero. Assumed to be modem-only (no router or Wi-Fi of its own). Confirm: ______ |
| Management | eero phone app only |
| Home subnet (first three numbers of any device address) | |
| DHCP range | |
| Can reserve fixed addresses (DHCP reservation)? | Yes. Settings, then Network Settings, then Reservations & Port Forwarding |
| Can change the DNS server it hands out? | Yes. Settings, then advanced network settings, then DNS, then Custom DNS |
| eero Plus subscription? | No, so the DNS setting is not blocked |
| IPv6 | Leave off for now (see below) |
| Port forwarding | Exists, stays unused |

## Router check result

Both required features exist, so the plan works with the current router. No upgrade is needed.

## eero specifics

### Reservations

- Reserve a fixed address for the Proxmox host and for each container or VM that needs one (see the address plan below).
- Make the reservation after the device has connected once, so the eero lists it.

### Custom DNS and Pi-hole

- Saving a DNS change reboots the eero network, so do it when nobody is online.
- eero sends DNS traffic from its gateway, so Pi-hole sees most requests as coming from the eero. Blocking works. Per-device stats in Pi-hole do not.
- Test Pi-hole from one PC first by setting that PC's own DNS to the Pi-hole address. Only then change the eero's Custom DNS, which applies to the whole network.
- To go back: turn Custom DNS off in the eero app, and the eero returns to the provider's DNS.
- If you enter more than one DNS server, check how the eero uses them. A public fallback keeps the internet working if the server is off, but some lookups may bypass Pi-hole.
- If you ever subscribe to eero Plus, the DNS setting will be grayed out until the Plus filters are turned off.

### IPv6

- Leave it off for now. Nothing in this plan needs it.
- With IPv6 on, devices may use an IPv6 DNS server and skip Pi-hole. The eero app can set custom IPv6 name servers, but then Pi-hole must handle IPv6 too.
- IPv6 addresses can be reached from the internet, which conflicts with the no-outside-access goal. A router firewall normally blocks unsolicited inbound traffic, but it is one more thing to check.
- Revisit it after everything runs. If it is already on, leave it for now.

### Port forwarding and UPnP

- Do not create port forwards.
- If the eero app has a UPnP option, keep it off.

## Rented gear

- The rented equipment is the eero. Note the monthly fee from the bill: ______
- Owning is a cost question, not a technical one, because the eero already does what the plan needs.
- Work out the break-even: purchase price divided by the monthly fee.
- If you buy, cover the same space as the rented units, check the model, and move the network to your own eero account.
- Swapping the eero causes a short outage, so do it when nobody is online.
- Revisit after the server and UPS are running.

## Spare gear: EdgeRouter X and access point (phase 2)

You found a Ubiquiti EdgeRouter X, a round Ubiquiti access point and a PoE injector (2026-12-08). They are not part of the first build.

**What they could do**

- Replace the rented eero, which saves the rental fee.
- Hand Pi-hole's address directly to devices as their DNS server, so Pi-hole shows per-device stats. The eero hides this.
- Support separate networks (VLANs), so smart devices could sit apart from everything else.

**Why not now**

- A misconfigured router takes the whole house offline, which is a lot for a first project.
- The access point needs Ubiquiti's controller software, which would run on a PC or the future server. Older models may not work with current software, so check.
- One access point may cover less than the eero mesh, and it may be older Wi-Fi.

**Before connecting anything**

- Read the PoE injector and power adapter labels for voltage (24 V versus 48 V) and match each adapter to its device.
- Factory reset the gear and update the firmware before connecting it to the internet.
- Do not expose the management page to outside traffic.

**Decision:** keep the eero for now. Revisit after the server and UPS are running, once you want to own the network, add VLANs, or get per-device Pi-hole stats. It can also act as a spare router or extra Ethernet ports in a pinch.

## Address plan

Reserve a block outside the router's automatic range for infrastructure. Write the real addresses in the table.

| Device | Reserved address | Notes |
|---|---|---|
| Router (eero gateway) | | Fixed by the eero |
| Proxmox host (`pve01`) | | Wired Ethernet, fixed |
| Pi-hole (`pihole`) | | Own address, fixed |
| Home Assistant (`homeassistant`) | | Fixed |
| Immich (`immich`) | | Fixed |
| Forgejo (`forgejo`) | | Fixed |
| Jellyfin (`jellyfin`) | | Fixed. Jellyfin's web port is 8096 on the home network only |
| Control tablet | | Reserved so it is easy to find |
| Info display | | Reserved |
| Samsung Smart TV | | Reserved so it is easy to find. Prefer Ethernet |
| MagicMirror (`magicmirror`) | | Fixed. Phase 2. Web page, default port 8080, home network only |
| Mirror Raspberry Pi | | Reserved. Phase 2. Wired if possible |
| Govee Wi-Fi gateway | | Reserved. Phase 2. Needs Wi-Fi and talks to Govee's cloud |
| Uptime Kuma (`uptimekuma`) | | Fixed. Phase 1 |
| ntfy (`ntfy`) | | Fixed. Phase 1, optional |
| Start page (`homepage`) | | Fixed. Phase 1 |
| File share (`fileshare`) | | Fixed. Phase 1 |
| Paperless-ngx (`paperless`) | | Fixed. Phase 2 |
| Reverse proxy (`proxy`) | | Fixed. Phase 2 |
| Audiobookshelf (`audiobookshelf`) | | Fixed. Phase 2 |
| Mealie (`mealie`), Homebox (`homebox`), wiki (`wiki`), Radicale (`radicale`) | | Fixed. Phase 2 |
| iperf3 (`iperf3`) | | Fixed. Phase 2 |
| FreshRSS (`freshrss`) | | Fixed. Phase 3 |
| Music Assistant (`musicassistant`) | | Fixed. Phase 3 |
| Now playing service (`nowplaying`) | | Fixed. Phase 3 |
| Photo frame (`immichframe`) | | Fixed. Phase 3 |
| Now playing display and photo frame Pi | | Reserved. Phase 3 |
| Record recognizer (`vinylid`) | | Reserved. Phase 3 |
| Game server (`minecraft`) | | Fixed. Phase 3, only with spare capacity |
| Camera recorder (`frigate`) and backup server (`pbs`) | | Fixed. Phase 4 |
| Ecowitt gateway | | Reserved. Phase 3, only if you choose Ecowitt soil sensors |

## DNS design

- The eero's Custom DNS points to the Pi-hole address.
- Do not experiment with Pi-hole while others are streaming.
- The server is the single point of failure for DNS. Decide on a fallback before switching the whole network.

## Rules

- The server uses Ethernet, not Wi-Fi.
- No port forwarding, and UPnP stays off. Jellyfin's automatic port mapping (UPnP) stays off too.
- If remote access is added later, the preference is Tailscale, which needs no port forwarding.
- TVs on the eero guest network may not see Jellyfin. Keep streaming devices on the main network.
- After pointing the eero's DNS at Pi-hole, open each streaming app on the TV (Netflix, Hulu, HBO Max, Prime, Disney+, YouTube, YouTube TV, Paramount). If one breaks, allowlist the blocked domain in Pi-hole, or turn Custom DNS off in the eero app.
- Wi-Fi uses WPA2 or WPA3 with a strong password, plus a guest network for visitors.
- Smart-home devices may move to their own network later. Not needed to start.

## See also

- `docs/phase_2/network-performance.md` for speed tests, Wi-Fi tuning and Zigbee channel choice
- `docs/phase_1/operations.md` for monitoring, local DNS names and alerts
- `docs/common/moving-plan.md` for what changes after the move
