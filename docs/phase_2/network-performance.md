# Network and Wi-Fi performance

Last updated: 2026-12-11

**Phase 2.** The goal is to get your network as close as practical to the speed you pay for, and to keep it there. You take a baseline in phase 1 (after the move and the server day), tune in phase 2, and re-test every few months. Because you are moving, redo this at the new place.

## The chain

Your speed is only as good as the slowest link:

1. **Your internet plan.** The speed you pay for.
2. **The modem.** You own it. Check that it supports your plan's speed and that your provider approves it.
3. **The router.** The rented eero. Check its Ethernet port speeds and its rated throughput.
4. **Cables and switches.** Wired links should run at 1 Gbps or better.
5. **Wi-Fi.** Placement, channels, band and the device's own Wi-Fi standard.

Each test below shows which link is the bottleneck.

## Step 1: measure a baseline

Record everything in the table at the end.

- [ ] Write down your plan's download and upload speed from your bill or provider.
- [ ] Wired test: connect your PC to the router by Ethernet, close other apps, and run a speed test. A browser speed test is fine.
- [ ] Wi-Fi test: run the same test at several spots (next to the router, a typical room, the farthest room).
- [ ] Repeat at a different time of day. Evening usage can lower speeds.
- [ ] Check the link speed your PC's network card negotiated. In PowerShell, run `Get-NetAdapter | Select-Object Name, LinkSpeed`. A gigabit port that shows 100 Mbps usually means a bad cable or port.
- [ ] Note latency (ping) and any dropped packets.

For the home network itself, run `iperf3` between your PC and the server. Start `iperf3 -s` on the server (a tiny `iperf3` container works), and run `iperf3 -c SERVER-ADDRESS` from the PC. This measures your own network without the internet in the way.

## Step 2: find the bottleneck

| Symptom | Likely cause | What to check |
|---|---|---|
| Wired speed is well below the plan | Modem, provider or a bad cable | Modem compatibility and rated speed, another cable, the provider's line test |
| Wired speed is fine, Wi-Fi is slow | Wi-Fi placement, channels or the device | Router position, band, channel width, the device's Wi-Fi standard |
| Fast near the router, slow far away | Range | Add a node with wired backhaul, or move the router |
| Slow only at night | Congestion or provider | Test at several times, and ask the provider |
| Wired link negotiates 100 Mbps | Cable or port | Replace the cable, try another port |
| High latency under load | Bufferbloat | Run a bufferbloat test, and check whether the router offers smart queue management |

## Step 3: tune

### Wired

- [ ] Use Cat6 (or Cat5e at least) cables with solid connectors, and replace any cable that links at 100 Mbps.
- [ ] Connect the server, the TV and anything heavy by Ethernet, not Wi-Fi.
- [ ] If your plan is faster than 1 Gbps, check whether the router's ports and your PC support 2.5 Gbps or more. A multi-gigabit switch is a later upgrade.

### Wi-Fi

- [ ] **Placement:** put the router or nodes in the open, high up, and away from metal, microwaves and thick walls. Test a few positions.
- [ ] **Wired backhaul:** if you add eero nodes, connecting them by Ethernet gives better speeds than a wireless link between nodes.
- [ ] **Channel width:** for crowded areas, 20 MHz on 2.4 GHz and 40 MHz on 5 GHz are safe starting points. Wider channels are faster but pick up more interference. Eero chooses channels automatically, so you may not be able to set these. Check what the app lets you change.
- [ ] **Band:** use 5 GHz (or 6 GHz if your devices support it) where possible. Keep 2.4 GHz for devices that need it.
- [ ] **Firmware:** keep the router, nodes and modem up to date.
- [ ] **Old devices:** one slow old device can drag a network down. Know which devices are Wi-Fi 4 or older.

## Zigbee and 2.4 GHz Wi-Fi

Zigbee and 2.4 GHz Wi-Fi share the same airwaves. When a Wi-Fi network sits on your Zigbee channel, devices show weak links and drop-outs.

- [ ] Home Assistant's guidance is to use Zigbee channel 15, 20 or 25. Channel 25 is clear of Wi-Fi channels 1 and 6, but is marginal next to Wi-Fi channel 11. Channel 15 sits between Wi-Fi 1 and 6 and gets noise from both.
- [ ] **Choose the Zigbee channel before you pair anything.** Changing it later means re-pairing the devices.
- [ ] Keep 2.4 GHz Wi-Fi on 20 MHz channels, so it leaves gaps for Zigbee.
- [ ] Keep the Zigbee stick away from USB 3 ports and other electronics, on an extension cable.
- [ ] Z-Wave uses a lower frequency and is not affected by Wi-Fi.
- [ ] With the eero you may not be able to choose the Wi-Fi channel, so choose the Zigbee channel by looking at which Wi-Fi channels your eero and your neighbors use.

## Step 4: keep it fast

- [ ] Run a speed test and an `iperf3` test every quarter, and after any change.
- [ ] Optional: a Speedtest Tracker container logs scheduled internet tests, so you see the trend and have evidence for the provider.
- [ ] Re-test after the move, after any router or modem change, and when something feels slow.
- [ ] Add a Home Assistant or monitoring alert if the speed drops far below the plan (optional).

## Upgrade path

1. Wired backhaul for any extra node.
2. A second eero node if a room stays weak.
3. A multi-gigabit switch if your plan and devices can use it.
4. Later, a dedicated router and access points with more control (see the spare Ubiquiti gear in `docs/phase_1/network-plan.md`).

## Results table

| Test | Where | Plan speed | Result | Date |
|---|---|---|---|---|
| Wired speed | PC at the router | | | |
| Wired `iperf3` | PC to server | | | |
| Wi-Fi speed | Next to the router | | | |
| Wi-Fi speed | Typical room | | | |
| Wi-Fi speed | Farthest room | | | |
| Latency | | | | |
| Zigbee channel | | | | |

## Checklist

- [ ] Take a wired and Wi-Fi baseline (phase 1, after the move)
- [ ] Pick the Zigbee channel before pairing (phase 1)
- [ ] Find the bottleneck and fix the worst one first
- [ ] Place the router or nodes, and try wired backhaul
- [ ] Set up the `iperf3` and optional Speedtest Tracker containers
- [ ] Re-test every quarter and after changes

## See also

- `docs/phase_1/operations.md` for monitoring and the iperf3 container
- `docs/common/sensor-plan.md` for radio planning
- `docs/common/moving-plan.md`, because you redo the baseline after the move
