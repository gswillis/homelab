# Soil moisture and garden sensors

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Last updated: 2026-12-17

**Phase 3.** Sensors for indoor plants and pots, and for outdoor pots, beds and gardens, reporting to Home Assistant. You own none yet, and you are moving, so hold purchases until you know the plants and the space. Product details come from December 2026 searches. Prices are from listings, some in euros, and vary by store.

## What it would look like

- A soil sensor in each pot or bed reports moisture (and often temperature) to Home Assistant.
- A dashboard shows every plant and its moisture, with low ones highlighted.
- A phone alert says "the fern is dry" with a plant name, only when it has stayed below a threshold for a while.
- Optional later: a rain check that skips outdoor alerts, a watering log, and automatic watering with a safe failsafe.

## Set expectations

- **Soil sensors are indicative, not precision.** Readings vary widely between brands, and they depend on the soil type and temperature. Calibrate each sensor.
- **Capacitive sensors are the type to buy** (they measure how soil changes an electric field). They suit this use better than cheap resistive probes, which corrode.
- **Use one brand per area**, so readings can be compared.

## Sensor options

| Option | Radio and hub | Pros | Cons | Approx. cost |
|---|---|---|---|---|
| **A. Zigbee soil sensor** | Your Zigbee stick | Fully local. Same setup as other sensors. A ThirdReality sensor is a single AA battery with a vendor-claimed battery life of up to 3 years. In one 10-sensor test, a Tuya ZG-303Z was picked as best Zigbee (moisture, air temperature and humidity, with calibration), but it has no outdoor rating | Few Zigbee sensors are rated for outdoors, and readings differ between brands | ThirdReality about 17 euros |
| **B. Ecowitt WH51 or WH52** | Sub-GHz radio to an Ecowitt gateway (such as the GW1200), then the official Ecowitt integration in Home Assistant | A "best overall" pick in the same test. Works locally. Good range for a garden. The WH52 adds soil temperature and conductivity | Needs the gateway. The sensor frequency must match your gateway and region. A single AA battery | WH51 from about $24, WH52 from about $33 (gateway extra) |
| **C. Xiaomi Mi Flora (Bluetooth)** | Bluetooth, through an ESP32 or a Bluetooth adapter | Small and slim with an IP55 rating, cheap | Mediocre battery life, and many users waterproof them themselves for outdoors | about 20 euros |
| **D. ESPHome DIY or Apollo PLT-1** | Wi-Fi ESP32 with a capacitive probe | Fully local and customizable | Wiring, calibration and power. Outdoor builds need a waterproof case. Battery life is months | Probes are very cheap. Boards extra |
| **E. Plant-brand sensors (for example FYTA Beam)** | Their own app and cloud | Plant database and easy start | Less local, and tied to the maker's app | about 35 euros |

**Leaning:** not decided. For indoor plants, Option A (Zigbee) fits your stick and your local-first goal. For a garden, Option B (Ecowitt) is the most proven outdoors, at the cost of a gateway.

## Indoor and outdoor

| | Indoor pots | Outdoor pots and beds |
|---|---|---|
| Sensors | One per plant or per group of similar pots | One per bed or zone, and one per important pot |
| Radio | Zigbee works well | Check the range, and the sensor's ingress rating |
| Weather | Not a concern | Freezing, rain, sun and snow. Check the battery's temperature range |
| Winter | Not a concern | Remove or protect sensors before hard freezes |
| Extras | A light sensor if useful | A rain forecast check to skip alerts |

## Counting sensors

- One sensor per distinct plant type or watering zone.
- For identical pots on one shelf, a sensor in one of them is often enough.
- Outdoors, one sensor per bed, plus one for a lawn zone if wanted.

Fill in this table once you know the plants:

| Plant or zone | Indoor or outdoor | Location | Sensor type | Watering rule |
|---|---|---|---|---|
| | | | | |
| | | | | |
| | | | | |

## Automations (placeholders)

Home Assistant syntax changes between versions, so check the documentation for your version first. Entity names follow `docs/common/naming-scheme.md` and are placeholders.

```yaml
alias: Fern is dry
triggers:
  - trigger: numeric_state
    entity_id: sensor.kitchen_soil_01_moisture
    below: 25
    for: "02:00:00"
actions:
  - action: notify.notify
    data:
      message: "The kitchen fern needs water"
```

- Require the reading to stay low for a while, so one odd reading does not alert.
- Send a single daily summary, instead of many alerts.
- Skip outdoor alerts if rain is forecast.
- Keep a simple watering log in a Home Assistant helper.

## Optional automatic watering

- Use a smart hose timer, a pump on an ESPHome relay, or a smart valve. Check each product's Home Assistant support and whether it relies on a cloud.
- **Always add a failsafe:** a maximum run time, and a leak sensor or flow limit, so a stuck valve cannot flood a room or yard.
- Keep mains wiring and outdoor valves to rated products and, where needed, an electrician.

## Batteries and upkeep

- Most sensors use one AA battery. Claimed life ranges from months to years. Use non-rechargeable batteries if you want to alert on low voltage.
- Add the sensors to the low-battery alert in `docs/phase_1/operations.md`.
- Re-calibrate when you change the soil or move the sensor.
- Record each sensor's battery type and the replacement date in `docs/common/devices.md`.

## Budget formula

Cost = (number of sensors) multiplied by the price of the type you pick, plus a gateway if you choose Ecowitt, plus batteries. Check current prices when you buy.

## Moving and timing

- You are moving soon, so do not buy sensors until you know the plants and the garden.
- Outdoor sensors depend on your climate, so choose after the move.
- Phase 3 builds on a working phase 1 with the Zigbee stick in place.

## Checklist

- [ ] List the plants and zones, indoor and outdoor
- [ ] Choose the sensor type for each area
- [ ] Check the outdoor sensors' ingress and battery temperature ratings
- [ ] Buy a few and test before buying many
- [ ] Calibrate each sensor (dry and wet readings)
- [ ] Add the dashboard, the dry alerts and the low-battery alerts
- [ ] Decide whether to add automatic watering, with a failsafe
- [ ] Add the sensors to `docs/common/devices.md` and `docs/common/sensor-plan.md`
