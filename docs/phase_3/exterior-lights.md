# Exterior holiday lights

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Last updated: 2026-12-10

**Phase 3.** Strings of outdoor lights switched by Home Assistant, alongside the tree (`docs/phase_3/christmas-tree.md`). You own no hardware for it yet, and you are moving, so the realistic target is next season. Plug prices come from retailer listings in December 2026 and vary by store.

## Current setup

- One set of roofline lights, with the strings joined in series (end to end), on a single plug that is **not** smart.
- The number of strings, their watts and the maximum number the maker allows to be joined are not known yet.
- Other zones (porch, trees, walkway) are undecided.

**Starting point:** one single-outlet outdoor smart plug for the roofline. Leave room to add zones later (a double plug, or more plugs). A plug-in smart plug moves with you when you move, unlike an in-wall switch.

Read the label on the strings before buying anything:

- [ ] Watts per string, and the total for the whole joined run
- [ ] The maximum number of strings the maker allows to be joined end to end
- [ ] Whether the plug sits on a GFCI outlet and under an in-use cover
- [ ] What else shares that outlet's circuit

## What it would look like

- One or more outdoor zones (for example the porch, the roofline and a tree or shrubs), each on its own plug or outlet.
- **On shortly before sunset, off at a set time.** The same schedule idea as the tree.
- **A holiday mode switch** in Home Assistant. When it is off, none of the holiday automations run, so you can disable everything after the season with one tap.
- **A dashboard card** for each zone, and an off button for all of them.
- With a metering plug, Home Assistant can notice a dead string or a tripped breaker.

## Things that are different outdoors

| Issue | What to know |
|---|---|
| **Cold** | Many outdoor smart plugs have an operating range that starts at freezing. For example, Zooz lists 32 to 104 degrees Fahrenheit for its ZEN05 and ZEN14 outdoor plugs, so winter use below 32 is outside the specification. Check the rated minimum temperature against your winter lows |
| **Weatherproofing** | Look for an IP65 (or better) rating. Use an in-use (bubble) cover on the outlet. Keep the plug off the ground and out of snow, with a drip loop in each cord |
| **GFCI** | Outdoor outlets should be GFCI protected. If a smart plug trips it, check the load and the connections |
| **Load** | Add up the watts on each string. The Zooz outdoor plugs list 960 W for incandescent lights, 150 W for LED bulbs, and 15 A resistive in total. Follow the plug's label |
| **Circuit** | Many outdoor outlets share a 15 A circuit with other outlets. Add up everything on the circuit |
| **Radio range** | Z-Wave signals must reach the plug through walls. Zooz lists up to 150 feet line of sight for the single plug, and Z-Wave Long Range for much more if your controller supports it. A mains powered repeater (your Wave Plug US, indoors) helps the mesh |
| **Your Wave Plug US** | It is for indoor use. Do not use it outdoors |
| **Power outage** | Decide whether the plug should return on or off after an outage, and check its restore setting |

## Options

| Option | What it is | Local? | Cold rating | Approx. cost |
|---|---|---|---|---|
| **A. Outdoor Z-Wave plug** | An IP65 plug that pairs to your Z-Wave stick. Zooz ZEN05 (single outlet) is about $34.95. The ZEN14 is a double plug with two independent outlets | Yes, through Home Assistant's Z-Wave integration | 32 degrees F and up for the Zooz plugs | Listing price, about $35 for the single |
| **B. Outdoor Wi-Fi plug with a wide range** | For example the Leviton Decora Smart outdoor plug: IP65, Matter, a wide operating range of -20 to 122 degrees F | Matter gives local control in Home Assistant. It also has a cloud app. Check Home Assistant's Matter integration for your model | -20 degrees F | Check listings |
| **C. Lutron Caseta outdoor plug** | An IP65 plug rated to -4 degrees F. Needs the Caseta smart bridge | Through the bridge | -4 degrees F | About $84.95 at one retailer, plus a bridge |
| **D. In-wall switch controlling an exterior outlet** | A smart switch inside the house, wired to an exterior GFCI outlet. Nothing smart sits outdoors | Yes, with a Z-Wave or Zigbee switch | Indoor | Switch plus an electrician for wiring |
| **E. Protected plug indoors or in a garage** | A plug inside a sheltered garage feeding an outdoor-rated cord out | Yes | Garage conditions | Plug price. Only if the cord can pass out safely without being pinched |

Notes from the Home Assistant community: Zooz outdoor Z-Wave plugs are a common recommendation, and one user found no reliable Zigbee outdoor plug. Cloud-only brands (for example Tuya based) are less suitable for local-first.

**Leaning:** not decided. If your winters stay above freezing, Option A fits your Z-Wave stick and local-first goal. If they drop below, choose Option B, C or D, or a plug with a wider rated range. Decide after the move, because the climate and the outlets will change.

## Plan the zones

| Zone | Outlet or plug | Watts | Notes |
|---|---|---|---|
| Front porch | | | |
| Roofline | Existing plug (not smart), strings in series | To check on the labels | Joined run, check the maker's limit |
| Trees and shrubs | | | |
| Walkway | | | |

Write the total watts per zone, and check each against the plug and the circuit.

## Safety

- Use outdoor-rated cords and plugs, and keep every connection covered and off the ground.
- Never overload a plug, a cord or a circuit. Follow each string's limit on how many can be joined end to end.
- Replace damaged cords and lights. Do not use damaged strings.
- Switch the lights off in a bad storm if you can do so safely, and inspect them after.
- Work from a stable ladder with a helper, and stay away from power lines.
- Have an electrician add or change outdoor wiring (Option D).
- Know where the GFCI reset and the breaker are.

## Example automations (placeholders)

Home Assistant syntax changes between versions, so check the documentation for your version first. Entity names follow `docs/common/naming-scheme.md` and are placeholders. `input_boolean.holiday_mode` is a helper you create.

```yaml
alias: Exterior lights on at dusk
triggers:
  - trigger: sun
    event: sunset
    offset: "-00:15:00"
conditions:
  - condition: state
    entity_id: input_boolean.holiday_mode
    state: "on"
actions:
  - action: switch.turn_on
    target:
      entity_id:
        - switch.outside_lights_01
        - switch.outside_lights_02
```

```yaml
alias: Exterior lights off at night
triggers:
  - trigger: time
    at: "23:00:00"
actions:
  - action: switch.turn_off
    target:
      entity_id:
        - switch.outside_lights_01
        - switch.outside_lights_02
```

## Before the server exists

A basic outdoor-rated outlet timer covers the schedule this season. Check its rating for outdoor use and for the load.

## Fit with the rest of the plan

- No new server software. It uses Home Assistant and the Z-Wave stick, or a Matter plug.
- It reuses the plug pattern from the tree. A holiday mode helper turns all of it off after the season.
- Outdoor plugs add outdoor Z-Wave devices, which extends the mesh if they are mains powered.
- The move changes the climate, the outlets and the radio layout, so decide the hardware after the move.

## Checklist

- [ ] List the strings, their watts and the zones
- [ ] Check the outlets: GFCI, in-use cover, and the circuit's other loads
- [ ] Check the winter low temperature against each plug's rated range
- [ ] Choose the option (A to E)
- [ ] Buy the plugs, and in-use covers if the outlets lack them
- [ ] After phase 1 works: pair the plugs, name them, and add the holiday mode helper and automations
- [ ] Test the off-time automation and the power-outage behavior
- [ ] After the season: switch holiday mode off and store the plugs
