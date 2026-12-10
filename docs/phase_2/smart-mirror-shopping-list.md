# Phase two shopping list: smart mirror

**Phase 2.** Part of the phase 2 docs. See `docs/README.md` for the full layout.

Last updated: 2026-12-08

You own none of this yet. Only the Raspberry Pi prices were checked (late 2026). Everything else is an estimate. Compare current listings before buying, and measure your wall spot first.

## Before buying anything

- [ ] Measure the wall space (width, height, depth)
- [ ] Choose portrait or landscape
- [ ] Find a power outlet nearby and a spot for the Pi's network cable
- [ ] Decide whether to reuse a display or buy one
- [ ] Decide on the mirror type (film, acrylic or glass)

## Thrift store frame option (undecided)

You are considering a thrift store mirror or frame, and leaning portrait. See `docs/phase_2/smart-mirror.md` for the full checks and the sizing table.

- A regular mirror is opaque. Reuse the frame only, and replace the glass with two-way acrylic or glass, or clear glass plus film.
- Shop for the frame first, measure its opening and depth (about 6 cm or more), then choose a monitor that fits.
- Wear gloves and eye protection when removing old glass. Test old paint for lead before sanding.

## Display

| Item | Spec | Qty | Approx. cost | Notes |
|---|---|---|---|---|
| Monitor or TV | 21 to 27 inches, 1080p is enough, 300 nits or more, thin bezel, HDMI input, can stand in portrait if you want it | 1 | $0 to $200 (estimate) | Brightness is the key spec. Check for dead pixels. Reusing a spare is cheapest. Marketplace works |

Check the brightness in the maker's spec sheet (nits or cd/m2). A dim screen is hard to read through a mirror.

## Computer

| Item | Spec | Qty | Approx. cost | Notes |
|---|---|---|---|---|
| Raspberry Pi 5 (1 GB) | Runs a fullscreen browser | 1 | $45 (checked) | Cheapest current Pi 5 |
| or Raspberry Pi 4 (2 GB) | Same job | 1 | $67.50 (checked) | A 1 GB Pi 4 is $35 and may be enough for a browser, but is tight |
| Power supply | The official one for your Pi model | 1 | $10 to $20 (estimate) | Use the right one. Under-powered Pis misbehave |
| microSD card | 32 GB or more | 1 | $8 to $15 (estimate) | Buy a name brand. A bad card is the usual cause of Pi trouble |
| Case with heat sink | For your Pi model | 1 | $5 to $20 (estimate) | Keep airflow behind the display |
| micro-HDMI to HDMI cable | Pi 4 and Pi 5 use micro-HDMI | 1 | $8 to $15 (estimate) | A right-angle plug helps in a tight frame |
| Ethernet cable | Short Cat6 | 1 | $5 to $10 (estimate) | Wired is more reliable than Wi-Fi. Wi-Fi also works |

Raspberry Pi prices have risen through 2026 because of the memory shortage, so check the current price. Pi Zero models stay cheap but are too slow for a browser.

## Mirror

Pick one.

| Item | Spec | Qty | Approx. cost | Notes |
|---|---|---|---|---|
| Two-way mirror film | Size of the glass or acrylic, plus a spray bottle and squeegee | 1 roll | $10 to $30 | Cheapest. Needs patience |
| Two-way acrylic sheet | About 3 mm thick, cut to the screen area plus 2 cm on each side | 1 | $40 to over $100 (estimate) | Light and easy to cut. Do not let the frame press on it |
| Two-way glass | 3 to 6 mm, cut by the supplier | 1 | $100 and up | Clearer reflection, heavier |
| Glass smart mirror | Brighter display through the glass | 1 | Higher (estimate) | Best picture |

Order to the visible screen area with 2 cm of overlap on every side, and do not join two pieces.

## Frame, backing and mounting

| Item | Spec | Qty | Approx. cost | Notes |
|---|---|---|---|---|
| Frame | Deep enough for the display and airflow, or a wooden frame you build | 1 | $30 to $80 (estimate) | Leave ventilation gaps |
| Black backing | Matte black card, foam board or paint | 1 | $5 to $15 (estimate) | Stops light leaking around the screen |
| Spacers or foam tape | Nylon spacers, or heavy-duty double-sided foam tape (VHB) | 1 set | $5 to $15 (estimate) | Holds the layers apart |
| Wall mounting | A French cleat or heavy-duty brackets, and anchors rated well above the total weight | 1 set | $10 to $30 (estimate) | Use studs if possible. Glass is heavy |
| Cable cover or clips | For power and HDMI | 1 | $5 to $15 (estimate) | Do not run cords inside walls |

## Tools and extras

- [ ] Measuring tape and a level
- [ ] Screwdrivers and a drill
- [ ] Stud finder
- [ ] Microfiber cloth and gloves, to keep fingerprints off the mirror
- [ ] Squeegee and spray bottle, if you use film
- [ ] A second person to lift the mirror and display onto the wall

## Software and accounts (no cost)

- [ ] MagicMirror in a container on the server
- [ ] A private calendar link (iCal)
- [ ] A weather source, and an API key if the provider needs one
- [ ] A few news feeds
- [ ] Store the calendar link and API keys in the password manager, never in git

## Rough totals

| Build | Approx. total |
|---|---|
| Lean: reused monitor, 1 GB Pi, film, DIY frame | about $135 |
| Mid: bought monitor, Pi 4 2 GB, acrylic, bought frame | about $300 to $350 |
| High: new bright monitor, Pi 4 2 GB, glass, solid frame and mounting | about $510 |

Only the Pi prices are checked. Treat the totals as a planning range.
