# Ideas for phase 3 and phase 4, ranked

Last updated: 2026-12-26 (all twenty ideas included)

Ten ideas for each phase, ranked by priority. On 2026-12-26 you chose to include all twenty ideas. They are now in the plan: phase 3 in `docs/phase_3/fun-projects.md` and phase 4 in `docs/phase_4/big-lifts.md`, with decisions D40 to D61 in the architecture.

## How the phases are defined

- **Phase 3: fun, medium goals.** Quality-of-life improvements and enjoyable projects that are not required. Already in phase 3: the Christmas tree, exterior lights, the live info dashboard and the garden sensors.
- **Phase 4: big lifts.** Long-term goals that need real money, wiring, an electrician or a second machine. Each one will be subdivided and prioritized later. The two ideas parked earlier (local cameras and the local voice assistant) are now phase 4 candidates.

## How I ranked them

Each idea was scored on value to you, effort and cost, fit with gear you already own or plan to own, what it depends on, and risk. Higher means do sooner. The ranking is a suggestion.

Facts below come from December 2026 searches where noted. Everything else is general knowledge, so check current documentation before buying or installing.

## Summary

| Rank | Phase 3 idea (fun, medium) | Effort | Fit |
|---|---|---|---|
| 1 | Lighting scenes and routines | Low to medium | Plugs and sensors you plan to own |
| 2 | Appliance cycle alerts | Low to medium | Needs the right sensor for each appliance |
| 3 | Movie night scene | Low | Samsung TV plus lights |
| 4 | Family photo frame from Immich | Medium | Immich plus a Pi and a screen |
| 5 | Multi-room music | Medium | Your 150 GB of music and Spotify |
| 6 | Climate comfort automations | Low to medium | Temperature and humidity sensors |
| 7 | Air quality and weather station | Medium | Shares a gateway with garden sensors |
| 8 | Guest mode | Low | The eero guest network |
| 9 | Window coverings | Medium to high | Best after the move |
| 10 | Local game server | Medium | Spare mini PC capacity |

| Rank | Phase 4 idea (big lift) | Effort | Why it ranks here |
|---|---|---|---|
| 1 | Offsite backup and redundancy | High | Protects what cannot be replaced |
| 2 | Local camera recording (Frigate) | High | Parked earlier. High security value |
| 3 | Smart EV charging and energy management | High | You own an EV, and it saves money |
| 4 | Network rebuild (own router, access points, VLANs) | High | Uses your spare gear. Isolation and stats |
| 5 | Structured wiring | High | Enables cameras and a better network |
| 6 | Entry and access (smart lock, doorbell) | Medium to high | Security and convenience |
| 7 | Local voice assistant | High | Parked earlier. Nice, not essential |
| 8 | Power resilience | Medium to high | Protects the system and the house |
| 9 | NAS and storage expansion | High | Only when data outgrows the SSD |
| 10 | Local AI services | Very high | Needs hardware you do not have |

# Phase 3: ten ideas

### P3-1. Lighting scenes and routines

- **What:** scenes such as "movie", "reading" and "goodnight", a sunrise wake-up, and path lights that come on with motion at night.
- **Why for you:** it uses the plugs, bulbs and motion sensors planned in the sensor plan, and it is the most noticeable daily improvement.
- **Needs:** smart bulbs or switches on Zigbee or Z-Wave (local), and the motion sensors from `docs/common/sensor-plan.md`.
- **Watch out:** smart bulbs behind ordinary wall switches stop working when the switch is off. Prefer smart switches, or tell the household to leave the switch on.
- **My take:** include first.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-2. Appliance cycle alerts

- **What:** a phone alert when the washer, dryer or dishwasher finishes, by watching power use or vibration.
- **Why for you:** you own a plug that measures power, and the alert saves forgotten laundry.
- **Needs:** a sensor that suits each appliance. A plug with power metering works only for appliances on an ordinary 120 V outlet, within the plug's limit (the Wave Plug US is rated up to about 15 A and 1800 W). A washing machine can run close to that limit, and dryers and ovens use 240 V.
- **Watch out:** for big or 240 V appliances, use a clamp-on energy monitor on the circuit (see P2-4) or a vibration sensor, not a smart plug. Follow the plug's load limits.
- **My take:** include, but choose the sensor per appliance.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-3. Movie night scene

- **What:** one button that dims the lights, turns on the Samsung TV and starts what you want to watch.
- **Why for you:** you have one TV, and it ties the lighting scenes together.
- **Needs:** Home Assistant's Samsung TV integration, and lights from P3-1. Check what it can do for your model, because powering a TV on is often the limit.
- **Watch out:** Samsung TVs sometimes drop off the network in standby.
- **My take:** include after P3-1.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-4. Family photo frame from Immich

- **What:** a screen that shows a slideshow of your Immich albums. Two community projects do this, ImmichFrame and Immich Kiosk, and both were active in autumn 2026.
- **Why for you:** you are moving photos home, and this makes them visible. It runs locally.
- **Needs:** Immich running, a Raspberry Pi and a display (or a tablet with a kiosk browser). Immich Kiosk shows a slideshow in any browser. ImmichFrame can blend several accounts.
- **Watch out:** a frame holds an API key to your library, so use a dedicated limited account and album. The tools are tied to Immich versions, and one ImmichFrame release needed Immich v3.2.0 or newer.
- **My take:** include.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-5. Multi-room music

- **What:** play music in several rooms at once from one library, using Music Assistant. It is free and open source, runs on Home Assistant or Docker, and brings streaming services and your own files into one library.
- **Why for you:** you use Spotify, and you have about 150 GB of your own music. It can play on speakers you already own, such as AirPlay, Chromecast and Sonos.
- **Needs:** speakers that support a protocol Music Assistant can use, and your Spotify account for that source.
- **Watch out:** a forum user reported a Spotify sign-in problem after one update, so expect occasional breakage. Check which protocols your speakers support.
- **My take:** include if you have or want more than one speaker.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-6. Climate comfort automations

- **What:** a bathroom fan that runs on humidity, fans that follow temperature, and a pause of heating or cooling when a window is open. A smart thermostat could join later if it is compatible.
- **Why for you:** the temperature and humidity sensors in the sensor plan make these easy.
- **Needs:** the sensors, a smart plug or switch for each fan, and a thermostat with a local integration, if you want that.
- **Watch out:** do not automate heating or cooling equipment you do not understand. Check what your system supports in the new home.
- **My take:** maybe, after the move.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-7. Air quality and weather station

- **What:** indoor air quality (CO2, particles) and an outdoor weather station, shown on the dashboards.
- **Why for you:** an Ecowitt gateway can serve both a weather station and the soil sensors from `docs/phase_3/garden-sensors.md`.
- **Needs:** sensors and a gateway. Check which are local and which need a cloud.
- **Watch out:** cheap air quality sensors vary a lot, so treat the numbers as a guide.
- **My take:** maybe.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-8. Guest mode

- **What:** a dashboard card with a QR code for the guest Wi-Fi, and a "visitors" scene for lights and quiet hours.
- **Why for you:** the household guide already says to give visitors the guest Wi-Fi.
- **Needs:** the eero guest network, and a dashboard.
- **Watch out:** devices on the guest network cannot reach your server, by design.
- **My take:** maybe. It is small.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-9. Window coverings

- **What:** motorized blinds or shades on a schedule or by sunlight.
- **Why for you:** comfort and some savings.
- **Needs:** battery or wired motors with Zigbee or Z-Wave, and careful measuring. It can be expensive.
- **Watch out:** it is windows-specific, so wait until you move and know the windows. Check whether you may modify them if you rent.
- **My take:** later.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

### P3-10. Local game server

- **What:** a Minecraft or similar server for the household on the home network.
- **Why for you:** it is fun, and it makes use of the server.
- **Needs:** a container with several GB of memory, depending on players. Keep it off the production VMs.
- **Watch out:** it can steal CPU and memory from the core services. With no remote access, only people on your network can join, unless you later add Tailscale.
- **My take:** low priority, and only if there is spare capacity.
- **Decision:** Included in phase 3 on 2026-12-26. See `docs/phase_3/fun-projects.md`.

# Phase 4: ten big lifts

Each of these will be subdivided into stages (research, decision, budget, install, test, document) when you choose to start it. See `docs/phase_4/phase-4-overview.md`.

### P4-1. Offsite backup and redundancy

- **What:** a second small machine that holds backups and a secondary Pi-hole, plus an offsite copy of what cannot be replaced (photos, documents, purchased music), in the cloud or at a trusted person's home.
- **Why for you:** your plan has one data SSD with no mirror, and the backups carry the risk. This is the biggest safety improvement.
- **Needs:** a second machine (Proxmox Backup Server, for example, is usually run on separate hardware), more storage, and an encrypted offsite copy.
- **Watch out:** every copy needs testing, and an offsite copy depends on your upload speed. Prices were not checked.
- **My take:** rank 1.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-2. Local camera recording (Frigate)

- **What:** an open-source recorder for IP cameras with object detection, working with Home Assistant. Everything stays in your house. This is the idea parked earlier as P2-2.
- **Needs:** cameras (PoE and wired are best), storage and hardware video decoding. Frigate's current advice favors a modern Intel mini PC using OpenVINO, and Coral accelerators are no longer recommended for most new installs. One user got about 30 days of continuous recording for 12 cameras on a purpose-sized drive.
- **Watch out:** video fills drives fast, so keep it off the photo SSD. One community user reported camera trouble on the same machine making their Zigbee network unreliable, so run it in its own VM. Think about privacy for visitors and neighbors.
- **Depends on:** structured wiring (P4-5) and ideally the network rebuild (P4-4).
- **My take:** rank 2.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-3. Smart EV charging and energy management

- **What:** a Level 2 charger with scheduling, time-of-use awareness and energy reporting in Home Assistant.
- **Why for you:** you own a Chevy Blazer EV.
- **Facts:** a community report says the GM Energy PowerUp 2 is a Delta AC MAX that works fully locally over OCPP, with no GM cloud. OpenEVSE has a built-in local integration, and some other chargers need OCPP or a cloud. One guide recommends choosing one scheduler (the car, the app, the charger or Home Assistant) and leaving the others off, using Home Assistant for alerts and energy reporting.
- **Needs:** an electrician and enough panel capacity, plus the panel monitor from P2-4. Do not use a smart plug on an EV charger.
- **Watch out:** installation costs and permits. Prices were not checked.
- **My take:** rank 3, after the move.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-4. Network rebuild

- **What:** your own router and access points (the spare Ubiquiti gear is a start), VLANs that isolate smart devices and guests, wired backhaul and per-device Pi-hole stats.
- **Needs:** a controller for the access points, a router change that can cut the internet for a while, and careful planning.
- **Watch out:** a mistake takes the whole house offline. Do it when nobody is online, after the core system is stable and after the move.
- **Depends on:** structured wiring (P4-5) for the best results.
- **My take:** rank 4.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-5. Structured wiring

- **What:** Ethernet runs to key rooms, wall jacks, a patch panel, a PoE switch and a small network cabinet.
- **Why for you:** it makes cameras, access points and TVs reliable and fast. It is the base for P4-2 and P4-4.
- **Needs:** cable, tools or a low-voltage contractor, and permission if you rent.
- **Watch out:** drilling and fire-stopping rules. Do it before the walls are finished and the furniture is set.
- **My take:** rank 5. Do it early in a new home if you plan the others.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-6. Entry and access

- **What:** a smart lock, a video doorbell and a garage door controller.
- **Needs:** a Z-Wave or Zigbee lock for local control. Many doorbells depend on a cloud, while PoE doorbells with a local stream work better with Frigate.
- **Watch out:** keep a physical key and a battery plan. Check your lease or association rules. Security products are only as strong as their updates.
- **My take:** rank 6.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-7. Local voice assistant

- **What:** talk to your home with Home Assistant's Assist, with speech handled in your house. This is the idea parked earlier as P2-3.
- **Facts:** the Voice Preview Edition speaker is $59 at its recommended price. Fully local speech recognition is recommended on an Intel N100 or better, and a lighter "Focused Local" mode handles limited commands on weaker hardware. ThirdReality launched a Voice & Music Assistant Dev Edition in May 2026 that works as both a voice endpoint and a Music Assistant player.
- **Watch out:** it is labelled a preview, and speech quality depends on your hardware and language. It shares the server with everything else.
- **Pairs with:** P3-5 (multi-room music).
- **My take:** rank 7.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-8. Power resilience

- **What:** a larger or online UPS for the network and server, outage notifications, a plan for a generator or home battery, and backup power for a sump pump if you have one.
- **Why for you:** it protects the system and reduces water damage during outages.
- **Needs:** runtime calculations, and an electrician for any generator or battery connection.
- **Watch out:** never connect a generator to the house without a proper transfer switch.
- **My take:** rank 8.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-9. NAS and storage expansion

- **What:** a separate NAS with mirrored drives for photos, documents and media. This revisits Option B.
- **Needs:** a 2-bay NAS and two drives, and an update to the backup plan. SSD prices are high in 2026, so check them.
- **My take:** rank 9. Do it only if your data outgrows the data SSD.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

### P4-10. Local AI services

- **What:** a local language model for Assist, smart tagging in Paperless-ngx, or search over your documents and photos.
- **Needs:** a strong graphics card or a lot of memory. Your mini PC is not sized for it.
- **My take:** rank 10. Revisit if you buy suitable hardware.
- **Decision:** Included in phase 4 on 2026-12-26. See `docs/phase_4/big-lifts.md`.

## Added later by you

| Idea | Phase | Where it went |
|---|---|---|
| Now playing display: "Sir is currently listening to ...", the last ten songs and "today's vibe" | Phase 3 | `docs/phase_3/now-playing-display.md` (D50) |
| Recognizing records on a dumb record player | Phase 3 | `docs/phase_3/vinyl-recognition.md` (D51) |

## What happened

All twenty ideas were accepted. New ideas can be added here in the same format.
