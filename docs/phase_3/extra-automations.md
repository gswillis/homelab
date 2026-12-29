# Phase 3 extra automations

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Last updated: 2026-12-24

These ten seasonal, ambient, and quality-of-life automations build on a working phase 1 server (`docs/phase_1/server-day-checklist.md`) and reuse sensors and services from phase 2 where noted. None are required. Add them one at a time, test each for a week, and keep manual controls working.

## 1. Movie night lighting and TV sync

- **What:** when the Samsung TV or Jellyfin starts playing a movie after sunset, dim nearby lamps or bias lighting to a warm scene. Bring them back up on pause or stop.
- **Needs:** a Zigbee or Z-Wave smart plug/dimmer on the living room lamp, plus Jellyfin or TV playback state in Home Assistant.
- **Watch out:** only trigger after sunset and when the room is occupied, so someone reading isn't dropped into the dark.
- [ ] Pair the lamp plug or bulb and add it to the `living_room` area
- [ ] Connect Jellyfin to Home Assistant and verify play/pause state updates
- [ ] Create the movie-mode scene and automation, with a dashboard toggle to override

## 2. Laundry done and appliance alerts

- **What:** detect when the washer or dryer finishes a cycle and send a phone alert (or blink a subtle nightlight) so damp loads do not sit overnight.
- **Needs:** a power-monitoring smart plug (rated for the appliance—never use a standard plug on a 240 V electric dryer) or a vibration sensor stuck to the side of the machine.
- **Rule:** require power draw to stay low for several minutes before alerting, so brief rinse pauses do not trigger false alarms.
- [ ] Check each appliance's voltage and max current rating before buying a plug
- [ ] Measure one full cycle's idle vs. active wattage
- [ ] Add the "cycle finished" automation using the alert paths in `docs/phase_1/operations.md`

## 3. Closet and pantry door lighting

- **What:** turn a closet or pantry light on the moment the door opens, and off when it closes.
- **Needs:** a Zigbee door contact sensor (`<room>_door_01`) and a smart bulb or LED strip controller.
- **Failsafe:** add a 10-minute auto-off timer in case a door is left ajar.
- [ ] Mount the contact sensor and verify open/close state in Home Assistant
- [ ] Add the open/close automation with the auto-off timeout
- [ ] Add the sensor to low-battery alerts

## 4. Adaptive circadian and bedside button lighting

- **What:** lights shift from bright, cool white during the day to dim, warm amber after dusk. A bedside Zigbee button changes behavior by time of day (single press for room toggle, double press for dim nightlight, long press for whole-room off).
- **Needs:** color-temperature-tunable Zigbee bulbs and a small wireless Zigbee button.
- [ ] Group the bulbs and pick daytime and evening color temperatures
- [ ] Configure the button actions in Home Assistant
- [ ] Keep the wall switch working normally so anyone can still turn lights on

## 5. Guest, party, and vacation modes

- **What:** Home Assistant `input_boolean` helpers (like `input_boolean.holiday_mode` in `docs/phase_3/exterior-lights.md`) that adjust automations cleanly:
  - **Guest mode:** disables aggressive motion-off timers and presence-based away actions.
  - **Party mode:** keeps common-area lights on and skips quiet-hour dimming.
  - **Vacation mode:** simulates occupancy with randomized evening lamps while you are away.
- [ ] Create the three helper toggles in Home Assistant
- [ ] Add conditions to relevant automations to respect each mode
- [ ] Add an auto-reset timer for party mode so it turns itself off the next morning

## 6. Smart IR/RF hub for "dumb" appliances

- **What:** a local ESPHome/MQTT infrared blaster lets Home Assistant control older fans, window AC units, heaters, or soundbars that only have a regular remote.
- **Safety:** never automate a space heater unattended unless it has its own tip-over and overheat protection and a strict auto-off timer.
- [ ] Record the remote codes for each target appliance
- [ ] Place the blaster with clear line of sight to the appliance's receiver
- [ ] Add dashboard buttons and schedules in Home Assistant

## 7. Indoor air quality and bathroom fan automation

- **What:** pair a bathroom humidity sensor (`bathroom_temp_01`) with a smart exhaust switch so the fan turns on automatically during showers and shuts off once humidity drops. Optionally add a CO₂ / PM2.5 sensor in the office to nudge you to crack a window.
- **Note:** in-wall exhaust fan switches involve mains wiring—hire an electrician if you are not comfortable with electrical work.
- [ ] Baseline normal vs. shower humidity levels for a week
- [ ] Add hysteresis (for example, turn on above 65%, turn off below 55% or after 30 minutes)
- [ ] Optionally add an office air quality sensor and threshold notification

## 8. Window-open climate interlock

- **What:** if heating or AC is running and an exterior window contact stays open for more than 5 minutes, send a gentle notification (or pause the thermostat).
- **Needs:** window contact sensors and a local-friendly thermostat integration.
- [ ] Add contact sensors to the windows you open most often
- [ ] Start with notifications only for two weeks before letting Home Assistant change the thermostat
- [ ] Add a condition to skip alerts when the HVAC is already off

## 9. Ambient status nightlight or e-ink glance

- **What:** one color Zigbee bulb (or small LED matrix) acts as a silent household status indicator—blue if a window is open at bedtime, amber on trash night, green/pulsing when laundry finishes.
- [ ] Pick 2–3 high-value statuses so the colors stay easy to remember
- [ ] Reset the indicator automatically once the condition clears or during quiet hours

## 10. Weather-aware morning routine

- **What:** pull National Weather Service or local forecast data into Home Assistant, the smart mirror (`docs/phase_2/smart-mirror.md`), or a morning summary notification to flag rain/snow, severe storms, or freeze warnings.
- [ ] Add a weather integration in Home Assistant
- [ ] Build a single morning digest notification instead of scattered alerts
- [ ] Optionally adjust exterior light timing on heavily overcast days

## See also

- `docs/phase_3/christmas-tree.md` and `docs/phase_3/exterior-lights.md` for seasonal lighting
- `docs/phase_3/info-dashboard.md` for sports and news displays
- `docs/phase_3/garden-sensors.md` for soil moisture and watering
