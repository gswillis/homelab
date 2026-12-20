# Phase 2: smart mirror

**Phase 2.** Part of the phase 2 docs. See `docs/README.md` for the full layout.

Last updated: 2026-12-08

A mirror with a screen behind it, showing the time, your calendar, the weather and news. The data comes from the web, not from sensors. The homelab fetches it and serves it, and a small device behind the mirror displays it.

**Status:** phase 2. Build the core system first (Proxmox, Home Assistant, backups, sensors). You own none of this hardware yet. See `docs/phase_2/smart-mirror-shopping-list.md` for everything to buy.

## How it works

```mermaid
flowchart LR
    WEB["Web - calendar link, weather, news feeds"] -.->|"fetched daily and on timers"| MAGIC
    subgraph SERVER["Homelab server"]
        MAGIC["MagicMirror in a container - builds the page"]
    end
    MAGIC -->|"home network"| PI["Raspberry Pi - fullscreen browser"]
    PI -->|"HDMI"| DISPLAY["Display behind a two-way mirror"]
```

- **MagicMirror²** is the open-source mirror software. It can run in server-only mode (in Docker, with no app window), and you open its page in a browser. The server does the fetching and holds the settings.
- **The Raspberry Pi** behind the mirror only runs a fullscreen browser pointed at the server's page. If it breaks, you swap a cheap Pi and nothing else is lost.
- **Modules** do the work. Defaults include a clock, calendar, weather, news feed and compliments. The community has written over a thousand more. Check the official docs for the current module list.
- **Project status:** MagicMirror has been community-led since January 2024, when its creator moved the repository to a community organization.

## More things the mirror could show

- **Sports scores and headlines** from the info dashboard (`docs/phase_3/info-dashboard.md`).
- **Recipes and the shopping list** from the household apps (`docs/phase_2/extra-services.md`).
- **A private calendar** from a Radicale server instead of Google, once remote access exists.
- Keep the mirror uncluttered. A few lines read better than a full page.

## Design choice

| Option | How it works | Pros | Cons |
|---|---|---|---|
| **A. Server hosts it, Pi shows it (chosen)** | MagicMirror runs in a container on the homelab. The Pi is a browser | Settings and secrets stay on the server and in one place. A dead Pi is a cheap swap | Mirror is blank if the server is off |
| B. Pi runs everything | MagicMirror on the Pi itself | Works even if the server is down | Calendar link and API keys live on a device in the wall. Needs a stronger Pi. Settings are in a second place |
| C. Home Assistant dashboard | The Pi shows a Home Assistant page | No extra software | Not built for calendar and news layouts |

## Data sources (all from the web)

| Info | Source | Notes |
|---|---|---|
| Time and date | The Pi or server clock | Set the time zone |
| Calendar | A private calendar link (iCal format) from Google Calendar or similar | The link works without a password, so treat it as a secret |
| Weather | A weather module. Some providers need a free API key | Check which providers the current module supports |
| News | RSS feeds from sites you choose | Pick a few |
| Greeting | The compliments module | Optional |

- All of this needs the internet. If the internet is down, the mirror keeps showing the last data and the clock.
- Modules refresh themselves on timers, so the information updates through the day without any action.
- Keep the calendar link and API keys in the password manager and in a settings file that is **not** committed to git. Commit a `config.example.js` with fake values.

## The display

- **Brightness matters most.** Only a fraction of the screen's light passes through the mirror. One source says about 11% for professional two-way glass, and another recommends monitors above 250 nits. Look for a spec of 300 nits or more.
- **A monitor is simpler than a TV.** Monitors wake and sleep predictably. TVs have smart menus, update prompts and standby behavior that get in the way.
- **A TV works if it is bright enough.** If you reuse one, a Pi or small device on HDMI is still the cleanest way to feed it.
- **Size:** measure the wall spot first. A 24 inch monitor is a common choice.
- **Black background.** The mirror software uses black, so only the text appears to float. Bright whites show best.
- **Orientation:** portrait or landscape, your choice. The stand or mount must allow it.

## The mirror surface

| Option | Reflect and see-through | Cost note | Notes |
|---|---|---|---|
| Two-way acrylic | About 70% reflective, 30% transparent | Cheaper, light | Easy to cut and drill. Can warp if the frame presses on it, for example as wood swells in humidity |
| Two-way glass | About 70% reflective, about 11% transparent | Over $100 for a good piece | Clearer reflection, but the display looks dimmer |
| Glass "smart mirror" | About 70% reflective, 30% transparent | Pricier | Brighter display through the glass, color neutral |
| Film on glass | Varies | A roll is about $10 to $30 | Cheapest. Takes patience to apply without bubbles |

Order the mirror to match the visible screen area, with about 2 cm of overlap on every side so the frame can hold it with no gaps. Do not join two pieces, because the seam shows.

## Using a thrift store mirror or frame

Status: undecided. You are leaning portrait and considering a thrift store mirror.

**The key fact:** an ordinary mirror is opaque. Its silvering blocks the screen, and mirror film cannot go over an existing mirror. A thrift store mirror gives you the **frame** only. You still replace the glass with a two-way acrylic or glass sheet, or with clear glass plus film. If a frame comes with clear glass, such as a picture frame, that glass can take the film directly.

**Shop for the frame first, then choose the display.** This avoids buying a screen that does not fit.

Check each frame or mirror:

- [ ] Inner opening size, measured width and height (note the orientation)
- [ ] Depth: the screen, the Pi and some airflow need room. Look for about 6 cm (2.5 inches) of depth or more, or plan to add a shallow box behind it
- [ ] Solid joints, no rot or insect damage, and a flat back
- [ ] Weight, and the hanging hardware it already has
- [ ] No heavy carved relief that would block the screen area
- [ ] A clear piece of glass, if it is a picture frame

**Easier alternatives:** a thrift store shadow box or deep picture frame, a new frame, or a simple wooden box you build.

### Portrait sizing

Approximate visible screen area of common 16:9 monitors. Check the maker's spec for your exact model.

| Monitor | Visible area, landscape | In portrait (width by height) |
|---|---|---|
| 22 inch | about 19.2 by 10.8 inches | about 10.8 by 19.2 inches |
| 24 inch | about 20.9 by 11.8 inches | about 11.8 by 20.9 inches |
| 27 inch | about 23.5 by 13.2 inches | about 13.2 by 23.5 inches |

The frame opening should be at least as big as the visible screen. The mirror sheet should be a bit larger than the opening, about 2 cm (0.8 inch) of overlap on each side. A mirror bigger than the screen is fine. The black backing hides the gap, and the screen looks like a floating panel.

### Portrait notes

- The monitor needs a stand or VESA mount that can rotate, or you mount it on a bracket.
- Rotate the display in the Pi's settings.
- Portrait gives fewer modules across and more rows, so plan the layout top to bottom.

### Safety

- **Removing old glass:** wear gloves and eye protection, and work with a helper. Old mirrors can be glued or pinned and can shatter. Tape the glass and wrap it before disposal.
- **Old paint:** frames from before 1978 may have lead paint. Test it with a lead test kit before sanding, and avoid dry sanding.
- **Weight:** a heavy frame plus a monitor needs strong anchors, ideally into studs.

### Order of decisions

1. Decide portrait or landscape, and the wall spot.
2. Shop for a frame and measure its opening and depth.
3. Choose a monitor that fits the opening.
4. Order the mirror sheet to match, with overlap.

## Building it

1. Measure the wall spot and pick the display size.
2. Buy the parts (`docs/phase_2/smart-mirror-shopping-list.md`).
3. Test everything on a table first: Pi, display, MagicMirror page.
4. Make the layers, front to back: mirror, spacer or frame lip, display, black backing. Use a frame deep enough for the display and airflow.
5. Leave ventilation space around the display and the Pi.
6. Route the power and HDMI cables neatly behind the frame. Keep mains cords clear of heat and do not run cords inside walls.
7. Mount with heavy-duty wall anchors rated well above the total weight, ideally into studs. Glass is heavy.
8. Set the Pi to start the browser automatically at boot.
9. Set the screen to turn off at night, using the display's own schedule or a setting on the Pi.

## Network and security

- Reserve an address for the Pi and for the `magicmirror` container.
- The MagicMirror page is reachable on the home network only. Do not forward ports.
- Do not add a camera or microphone. They are not needed.
- Do not put calendar links or API keys in git.

## Failure modes

- **Server off:** the mirror shows an error or goes blank until the server returns. This is the cost of Option A.
- **Internet down:** calendar, weather and news stop updating, and the clock keeps running.
- **Pi fails:** replace it and flash the same setup. Keep notes in git.
- **Screen stays on all night:** set the schedule so the screen is off when no one is around.

## Budget (rough, phase 2 only)

The $1,200 ceiling covers phase one. Phase 2 is extra. Only the Raspberry Pi prices below were checked (late 2026). Everything else is an estimate to compare against current listings.

- Display: $0 to $200, depending on reuse
- Raspberry Pi: $35 to $75, plus accessories
- Mirror: about $10 to $30 for film, or $40 to well over $100 for acrylic or glass (estimate)
- Frame, mounting and cables: $30 to $100
- **Rough total:** about $135 to $510

## Checklist

- [ ] Decide the location, size and orientation (measure the wall)
- [ ] Decide to reuse a display or buy one
- [ ] Buy the mirror material, sized to the display
- [ ] Buy the Pi, power supply, SD card, case and micro-HDMI cable
- [ ] Buy the frame, backing and mounting hardware
- [ ] Deploy the `magicmirror` container on the server
- [ ] Add a calendar link, weather, and news feeds, with secrets kept out of git
- [ ] Set up the Pi kiosk browser and the nightly screen schedule
- [ ] Test the server-off and internet-down cases
- [ ] Mount and tidy the cables
