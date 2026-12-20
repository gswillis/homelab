# Water leak sensors (Govee)

Last updated: 2026-12-09

Phase 2. This is reserved space for Govee water leak sensors. Nothing is decided yet. The models you own or plan to buy are not known, so this doc lists the questions, the integration routes and the design rules. Fill in the blanks when you know more.

Leak sensors are safety devices. They protect against water damage, so design them so an alert still reaches you if the server is off.

## Status

| Item | Value |
|---|---|
| Models owned or planned | ______ (write the model numbers from the boxes, such as H5054 or H5058) |
| Gateway model | ______ (such as H5040 or H5043) |
| Number of sensors | ______ |
| Where they will go | ______ |
| Home Assistant route chosen | Not decided (see below) |

## How Govee leak sensors work

- Govee sells leak detectors that talk to a **Wi-Fi gateway**. The gateway sends app notifications and emails. A gateway is sold in a bundle with sensors. The GoveeLife Water Leak Detector 2 (models H5043 gateway and H5058 sensors) listed at $62.99 in a bundle, and the gateway is not sold alone.
- The H5054 sensor is **433 MHz radio only**. It reaches the Govee cloud only through the H5040 Wi-Fi gateway. The H5058 sensors also use a gateway.
- So Govee leak sensors depend on the gateway and Govee's cloud for app alerts. That is a step away from your local-first goal, which is why the routes below matter.
- The sensors work on their own with the Govee app. They do not need the homelab, so they can protect you before the server exists.

## Routes into Home Assistant

| Route | How it works | Pros | Cons |
|---|---|---|---|
| A. Community cloud integration | A custom integration (installed through HACS) reads leak status through your Govee account. Its release notes list support for H5058, H5054, H5055 and the H5043 hub | No extra hardware. Gets battery and wet or dry status | Third-party code, not official. Uses Govee's cloud. It changes often. Needs the gateway |
| B. Local radio (rtl_433) | A cheap USB radio dongle (SDR) listens for the 433 MHz sensor messages, and rtl_433 sends them to Home Assistant over MQTT. This works for the H5054 | Fully local. No cloud or account | More setup (Docker, MQTT, a USB dongle). One more USB port. Works for 433 MHz models only. Check your exact model |
| C. Official Bluetooth integration | Home Assistant has a Govee Bluetooth integration for some Govee devices | Official | Check its supported-devices list. Leak sensors may not be on it |
| D. Zigbee or Z-Wave leak sensors | Different sensors that pair straight to your radio sticks | Fully local. No gateway. Same setup as your other sensors | A different product, not Govee |

You can combine routes. For example, keep the Govee gateway for its own app alerts and use route B for Home Assistant, because the sensors transmit to both.

**Leaning:** not decided. Route B or D fits the local-first goal best. Route A is the easiest. Verify any route against the current documentation for your exact model before buying.

## Design rules

- **Layer the alerts.** Do not depend on Home Assistant alone. Keep the gateway's own alerts as one layer, and a Home Assistant automation as a second layer.
- **Add a local audible alarm** if the sensors sit where you will not hear a phone, such as a basement. Phone notifications go through your phone's push service, so they are not fully local.
- **Place sensors where leaks start:** by the water heater, washer, dishwasher, under sinks, near a sump pump, and at the lowest point of a basement.
- **Test them monthly.** Touch the contacts with a wet finger and confirm the alert reaches you.
- **Check batteries** every few months. Record the battery type and the date you replaced it.
- **Network:** the gateway needs Wi-Fi. Reserve an address for it. Check whether it supports the band your network uses.
- **Moving:** the gateway must be set up again on the new Wi-Fi after you move.

## Naming

Follow `docs/common/naming-scheme.md`: `<room>_leak_01`, for example `basement_leak_01` or `kitchen_leak_01`.

## Example automation (placeholder)

Home Assistant syntax changes between versions, so check the documentation for your version first. The entity name is a placeholder.

```yaml
alias: Water leak alert
triggers:
  - trigger: state
    entity_id: binary_sensor.basement_leak_01
    to: "on"
actions:
  - action: notify.notify
    data:
      title: Water leak
      message: "Basement leak sensor is wet"
```

## Budget (rough)

Only the gateway bundle price was found in a listing. The rest are estimates.

| Item | Approx. cost |
|---|---|
| Govee gateway plus sensors bundle | about $50 to $63 (listings) |
| USB radio dongle (SDR) for route B | roughly $30 to $40 (estimate, not checked) |
| Extra sensors | check current listings |

## Checklist

- [ ] Write down the model numbers (sensors and gateway) in `docs/common/devices.md`
- [ ] Decide the Home Assistant route (A, B, C or D)
- [ ] If route B, plan one more USB port on the server and an SDR dongle
- [ ] Place the sensors and test each with a wet finger
- [ ] Set up the layered alerts and a local audible alarm
- [ ] Reserve an address for the gateway
- [ ] Add the sensors to the device inventory and the naming scheme

## See also

- `docs/common/sensor-plan.md` for how many leak sensors a home typically needs and where
- `docs/phase_1/operations.md` for the alert paths (section 2)
- `docs/phase_2/extra-services.md` for freeze and door alerts (section 3)
