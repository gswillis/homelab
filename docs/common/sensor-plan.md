# Sensor plan: how many of each, per room

Last updated: 2026-12-11

A planning guide for how many sensors and plugs a home like yours typically needs, room by room. Your new home's layout is not known yet, so this is a **template with starting counts** to adjust once you have a floor plan. Nothing here is bought.

Counts are rules of thumb, not requirements. Start with fewer sensors in the places that matter (water and freezing), then add as you learn what you actually use.

## Sensor types

| Type | Short name | What it does | Radio | Notes |
|---|---|---|---|---|
| Temperature and humidity | T | Comfort, freeze risk, humidity, bathroom fans | Zigbee (the Shelly BLU H&T ZB) | You own one |
| Door or window contact | C | Open or closed. Entry doors, garage door tilt | Zigbee or Z-Wave | Battery |
| Motion | M | Lights and presence in halls and entries | Zigbee or Z-Wave | Battery. Avoid overlapping coverage |
| Water leak | L | Wet or dry under sinks, appliances and at the lowest point | Govee (see `docs/phase_2/water-sensors.md`) or Zigbee or Z-Wave | The most valuable sensor to have |
| Smart plug | P | Lamps, the tree, exterior lights | Z-Wave (you own the Wave Plug US) or Zigbee | Mains powered, so it also repeats the radio signal |
| Smoke and CO alarm that reports | S | Reports to Home Assistant | Varies | Home Assistant only listens. Never replace certified alarms. Follow local code for how many you need |

## Starting counts for a typical home

This example assumes a three-bedroom, two-bathroom house with a basement and an attached garage. Change the rows to match your home.

| Room or area | T | C | M | L | P | S | Notes |
|---|---|---|---|---|---|---|---|
| Living room | 1 | 1 | 1 | 0 | 2 | 0 | Lamp and tree plugs. Contact on the patio door if there is one |
| Kitchen | 0 | 1 | 1 | 2 | 1 | 0 | Leak sensors at the sink and the dishwasher. Add one at a fridge water line |
| Dining room | 0 | 0 | 0 | 0 | 0 | 0 | Usually nothing |
| Primary bedroom | 1 | 1 | 0 | 0 | 1 | 1 | Temperature and humidity for comfort and automations |
| Bedroom 2 | 1 | 1 | 0 | 0 | 0 | 1 |  |
| Bedroom 3 or office | 1 | 1 | 0 | 0 | 1 | 1 |  |
| Main bathroom | 1 | 0 | 0 | 1 | 0 | 0 | Humidity can drive the fan. Leak by the toilet or sink |
| Second bathroom | 1 | 0 | 0 | 1 | 0 | 0 |  |
| Hallways | 0 | 0 | 1 | 0 | 0 | 1 | One motion sensor per hallway or stair, no overlap |
| Entry | 0 | 1 | 1 | 0 | 0 | 0 | Front door contact |
| Basement | 2 | 0 | 1 | 3 | 1 | 1 | Water heater, lowest point or sump pump, and one more. Two temperature sensors: one for freeze risk, one for humidity |
| Laundry room | 0 | 0 | 0 | 2 | 0 | 0 | Washer and utility sink |
| Garage | 1 | 2 | 0 | 0 | 1 | 0 | Garage door tilt sensor and the entry door. Temperature for freeze risk |
| Exterior | 0 | 0 | 0 | 0 | 3 | 0 | Roofline, porch and a spare. Outdoor-rated plugs only |
| **Total** | **9** | **8** | **5** | **9** | **10** | **5** | |

**Already owned:** 1 temperature sensor (Shelly BLU H&T ZB) and 1 smart plug (Shelly Wave Plug US).

**Still to buy, at these counts:** 8 temperature and humidity sensors, 8 door or window contacts, 5 motion sensors, 9 leak sensors, 9 smart plugs, and up to 5 alarms that report (only if you replace or add alarms anyway).

## Rules of thumb

- **Temperature and humidity:** one in each sleeping area, one in each unconditioned space (basement, garage, attic) for freeze and humidity alerts, and one in each bathroom with a fan. At least one per floor.
- **Door and window contacts:** every exterior door, the garage door, and ground-floor windows you want to know about. Skip upstairs windows unless you have a reason.
- **Motion:** halls, stairs and entries, where lights should react. One per space, without overlap.
- **Water leak:** one at every place water can leak: under kitchen and bathroom sinks, dishwasher, fridge water line, washer, water heater, sump pump, the lowest point of the basement, and a utility sink. Count these first, because they save the most money.
- **Plugs:** lamps, the tree, exterior lights, fans. Do not use them for heaters or an EV charger.
- **Smoke and CO:** follow your local code and keep the certified standalone alarms. Reporting alarms are optional.

## Plants and garden (phase 3)

Soil moisture sensors are counted separately, because they depend on your plants and garden. See `docs/phase_3/garden-sensors.md`.

| Plant or zone | Indoor or outdoor | Sensors | Notes |
|---|---|---|---|
| | | | One per plant type or watering zone |

## Radio planning

- Battery sensors do not repeat the radio signal. Mains-powered devices such as plugs do.
- Spread mains-powered devices around the house, so every area is near a repeater. Check each sensor's signal after pairing.
- Zigbee and Z-Wave behave differently through walls and floors. Place the sticks on extension cables, away from USB 3 ports, and move them if signals are weak.
- Pick the Zigbee channel before pairing. See `docs/phase_2/network-performance.md`.
- Counts are about a hundred devices at most in a normal home, which both radios handle. Do not worry about the totals.

## Which phase buys what

| Phase | Sensors and plugs |
|---|---|
| Phase 1 | The temperature sensor and plug you own, plus a few door contacts and motion sensors to try automations |
| Phase 2 | Water leak sensors, freeze alerts in the basement and garage, door and garage contacts, exterior plugs, and any reporting alarms |
| Phase 3 | Tree and exterior light plugs |

## Worksheet to fill in after the move

| Room or area | T | C | M | L | P | S | Notes |
|---|---|---|---|---|---|---|---|
| | | | | | | | |
| | | | | | | | |
| | | | | | | | |
| **Total** | | | | | | | |

## Budget formula

Cost = (number of each type) multiplied by the current price of that type. Check current prices when you buy. Add batteries, which most sensors use, and note each battery type and the date it was replaced in `docs/common/devices.md`.

## Checklist

- [ ] Get or draw a floor plan of the new place
- [ ] Fill in the worksheet, room by room
- [ ] Mark water leak spots first
- [ ] Pick radios for each type (Zigbee for most battery sensors, Z-Wave for plugs, or whatever the product supports)
- [ ] Add the planned devices to `docs/common/devices.md`
- [ ] Name them with `docs/common/naming-scheme.md`

## See also

- `docs/phase_1/operations.md` for low-battery alerts
- `docs/phase_2/network-performance.md` for choosing the Zigbee channel before pairing
