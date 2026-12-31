# Phase 3 fun projects

Last updated: 2026-12-26

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Ten fun, medium-sized projects chosen from `docs/common/ideas-phase-3-4.md` on 2026-12-26. They are quality-of-life improvements, not requirements. Do them after phase 1 works, one at a time. Details come from December 2026 searches where noted, so check current documentation first. Other phase 3 docs: the Christmas tree, exterior lights, info dashboard, garden sensors, now playing display and vinyl recognition.

## 1. Lighting scenes and routines

- **What:** scenes such as "movie", "reading" and "goodnight", a sunrise wake-up, and path lights that come on with motion at night.
- **Needs:** smart bulbs or switches on Zigbee or Z-Wave, and the motion sensors from `docs/common/sensor-plan.md`.
- **Watch out:** smart bulbs behind ordinary wall switches stop working when the switch is off. Prefer smart switches, or leave the switch on.
- [ ] Pick bulbs or switches per room, and note the radio
- [ ] Create the scenes in Home Assistant
- [ ] Add the sunrise routine and the night path lights
- [ ] Tell the household how the switches should be left

## 2. Appliance cycle alerts

- **What:** a phone alert when the washer, dryer or dishwasher finishes.
- **Needs:** a sensor that suits each appliance. A metering plug works only for appliances on a 120 V outlet, within the plug's limit (the Wave Plug US is rated up to about 15 A and 1800 W). Dryers and ovens use 240 V, so use a clamp-on energy monitor on the circuit or a vibration sensor.
- **Watch out:** a washing machine can run close to the plug's limit. Check the appliance label.
- [ ] Check the label of each appliance (volts, amps)
- [ ] Choose the sensor type per appliance
- [ ] Set the "done" rule (power low for several minutes)
- [ ] Route the alert through the alert paths in `docs/phase_1/operations.md`

## 3. Movie night scene

- **What:** one button that dims the lights, turns on the Samsung TV and starts what you want to watch.
- **Needs:** Home Assistant's Samsung TV integration, and the lights from project 1. Check what it can do for your model, because powering a TV on is often the limit.
- **Watch out:** Samsung TVs sometimes drop off the network in standby.
- [ ] Check the TV integration's features for your model
- [ ] Build the scene and test it
- [ ] Add a dashboard button

## 4. Family photo frame from Immich

- **What:** a screen that shows a slideshow of your Immich albums, using ImmichFrame or Immich Kiosk. Both were active in autumn 2026.
- **Needs:** Immich running, a Raspberry Pi and a display, or a tablet in a kiosk browser.
- **Watch out:** a frame holds an API key to your library, so use a dedicated limited account and album. The tools are tied to Immich versions, and one ImmichFrame release needed Immich v3.2.0 or newer.
- [ ] Create a dedicated Immich user and an album for the frame
- [ ] Choose ImmichFrame or Immich Kiosk and check the version match
- [ ] Set up the Pi or tablet and the display
- [ ] Keep the key in the password manager

## 5. Multi-room music

- **What:** play music in several rooms from one library with Music Assistant, which brings Spotify and your own files together. It is free and open source.
- **Needs:** speakers that support a protocol Music Assistant can use (such as AirPlay, Chromecast or Sonos), and your Spotify account.
- **Watch out:** a forum user reported a Spotify sign-in problem after one update, so expect occasional breakage.
- [ ] List the speakers and their protocols
- [ ] Install Music Assistant and add Spotify and the Jellyfin or file library
- [ ] Group the speakers and test
- [ ] Connect it to the now playing display

## 6. Climate comfort automations

- **What:** a bathroom fan that runs on humidity, fans that follow temperature, and a pause of heating or cooling when a window is open.
- **Needs:** temperature and humidity sensors, a smart plug or switch for each fan, and a thermostat with a local integration if you want that.
- **Watch out:** do not automate heating or cooling equipment you do not understand. Check what your system supports at the new home.
- [ ] Identify the HVAC equipment at the new home
- [ ] Add the fan automations
- [ ] Add the window-open pause, if the thermostat supports it

## 7. Air quality and weather station

- **What:** indoor air quality (CO2, particles) and an outdoor weather station, on the dashboards.
- **Needs:** sensors and a gateway. An Ecowitt gateway can also serve the soil sensors (`docs/phase_3/garden-sensors.md`).
- **Watch out:** cheap air quality sensors vary a lot. Treat the numbers as a guide.
- [ ] Choose the sensors and check whether they are local
- [ ] Place them, and add the dashboard

## 8. Guest mode

- **What:** a dashboard card with a QR code for the guest Wi-Fi, and a "visitors" scene.
- **Needs:** the eero guest network and a dashboard.
- **Watch out:** devices on the guest network cannot reach your server, by design.
- [ ] Create the QR code card
- [ ] Build the visitors scene
- [ ] Add a private mode for the now playing display

## 9. Window coverings

- **What:** motorized blinds or shades on a schedule or by sunlight.
- **Needs:** battery or wired motors with Zigbee or Z-Wave, and careful measuring. It can be expensive.
- **Watch out:** wait until after the move. Check whether you may modify windows if you rent.
- [ ] Measure the windows at the new home
- [ ] Choose motors and the radio
- [ ] Start with one window, and add the schedule

## 10. Local game server

- **What:** a Minecraft or similar server for the household on the home network.
- **Needs:** a container with several GB of memory, depending on players. Keep it off the production VMs.
- **Watch out:** it can use CPU and memory the core services need. With no remote access, only people on your network can join, unless you later add Tailscale.
- [ ] Check spare capacity in Proxmox first
- [ ] Create the `minecraft` container with a memory limit
- [ ] Back up the world, and test a restore
