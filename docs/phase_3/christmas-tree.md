# Automating a "dumb" Christmas tree

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Last updated: 2026-12-10

**Phase 3.** A tree with ordinary lights, switched on and off by Home Assistant. Phase 3 is seasonal fun that builds on a working phase 1 server. You own no hardware for it yet, and the tree season is nearly over, so the realistic target is next year. Prices below are rough estimates and were not checked.

## What it would look like

- The tree plugs into a smart plug instead of the wall. Home Assistant switches the plug.
- **On at dusk:** the tree comes on shortly before sunset.
- **Off at bedtime:** it switches off at a set time, so it is never left on all night. This is a safety gain over a manual switch.
- **A dashboard card:** one button on the control tablet or the Home Assistant app for the tree.
- **Optional extras:** turn the tree on when someone arrives home, or only on certain days. With a metering plug, Home Assistant can also notice if the draw drops to zero while the tree should be on, which can mean a dead string or a tripped fuse.

## What you need

| Option | What it is | Local? | Effort | Approx. cost |
|---|---|---|---|---|
| **A. Smart plug (recommended start)** | A plug between the wall and the tree. The tree's lights stay as they are | Yes, with a Z-Wave or Zigbee plug | Low | Plug about $15 to $40 (estimate) |
| B. WLED lights | An ESP32 board running WLED, driving addressable LED strings. Gives colors, effects and dimming | Yes. WLED has a Home Assistant integration | High. Wiring and power sizing | Board $5 to $15, LEDs $20 to $60, power supply $15 to $30, wire and fuse about $10 (estimates) |
| C. Ready-made smart tree lights | Commercial smart light sets | Check each product's Home Assistant support. Some rely on the maker's cloud | Low to medium | Check listings |

For a "dumb" tree, start with **Option A**. You can add B or C later if you want colors and effects.

### Option A parts

- [ ] A smart plug that pairs to your radio sticks (Z-Wave or Zigbee), with power metering if possible
- [ ] Or reuse the Shelly Wave Plug US you already own, if it is not busy with the tablet charging idea. It is rated up to about 15 A and 1800 W, supports resistive and capacitive loads, and measures power
- [ ] A short, good-quality indoor extension cord if the outlet is far, and only if the tree's cord needs it

## Check the tree first

- [ ] **Total power:** add up the watts printed on the light strings or the tree's label. Stay below about 80% of the plug's rating. LED trees are usually small loads. A very large incandescent tree can be several hundred watts.
- [ ] **Controller behavior:** many pre-lit trees have a controller or foot pedal. When power returns, do the lights come back on in the last mode, or do they wait for a button press? If they wait, a plug cannot switch them on by itself, and you need to bypass the controller or choose another option.
- [ ] **Plug and cord ratings:** use only indoor-rated gear. Follow the label limit for how many strings can be joined.
- [ ] **Real or artificial:** a real tree needs water every day and adds a fire risk when dry. Never rely on a schedule alone.

## Safety

- Keep the plug visible and clear of the tree skirt and decorations, so heat cannot build up.
- Replace any damaged cord or plug, and never overload a plug or a power strip.
- Turn the lights off when nobody is home or asleep. Use the evening off-time automation for this.
- Keep water away from the plug. If you use a real tree, put a leak sensor under the stand if you have one (see `docs/phase_2/water-sensors.md`).
- Smart plugs add one more thing that can fail. Know where the manual switch or the wall plug is.
- Do not use this plug with an EV charger or other heavy continuous loads.

## Example automations (placeholders)

Home Assistant syntax changes between versions, so check the documentation for your version first. The entity name is a placeholder that follows `docs/common/naming-scheme.md`.

```yaml
alias: Tree on at dusk
triggers:
  - trigger: sun
    event: sunset
    offset: "-00:15:00"
actions:
  - action: switch.turn_on
    target:
      entity_id: switch.living_room_tree_01
```

```yaml
alias: Tree off at bedtime
triggers:
  - trigger: time
    at: "23:00:00"
actions:
  - action: switch.turn_off
    target:
      entity_id: switch.living_room_tree_01
```

## Before the server exists

This season, a basic outlet timer (about $10 to $15, estimate) does the on and off schedule with no setup. It is not part of the homelab, but it covers the safety goal of not leaving the tree on all night.

## Fit with the rest of the plan

- No new server software. It uses Home Assistant and the Z-Wave or Zigbee stick from phase 1.
- It reuses the plug pattern from the tablet-charging idea.
- After the season, the same plug can control lamps or other decorations.
- You are moving soon, so the Z-Wave layout may change. The plug can be re-added after the move.

## Checklist

- [ ] Check the tree's lights: type, total watts and controller behavior
- [ ] Choose the option (A, B or C)
- [ ] Decide whether to reuse the Wave Plug or buy another plug
- [ ] After phase 1 works: pair the plug, name it with the naming scheme, and add the two automations
- [ ] Add a dashboard card for the tree
- [ ] Test the off-time automation
- [ ] After the season: disable the automations and store the plug, or reuse it
