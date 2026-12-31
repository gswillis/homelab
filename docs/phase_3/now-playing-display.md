# Now playing display

Last updated: 2026-12-26

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

A screen outside your office that shows what you are listening to. It would read, for example, "Sir is currently listening to TRACK by ARTIST", then a list of the last ten songs, then a line such as "Today's vibe is mellow 90s alternative". The name is a setting, so you can change it. You own no hardware for it yet. Facts come from December 2026 searches, and tools change, so check current documentation before building.

## What it would show

- **Now playing:** the title, artist and album art of the current song, with your name.
- **Last ten songs:** a short list with times.
- **Today's vibe:** one sentence summarizing the day's listening.
- **Idle state:** a clock or a quiet screen when nothing is playing.
- **Private mode:** a switch that hides the screen when visitors are over.

## Where the songs come from

| Source | How it reaches the display | Notes |
|---|---|---|
| Spotify | Home Assistant's Spotify integration shows the current track as a media player | Check the integration's requirements for your account |
| Your own music in Jellyfin | The Jellyfin integration reports what is playing on each client | Local |
| Music Assistant players | Music Assistant exposes players to Home Assistant | If you set up multi-room music |
| The record player | The recognition setup in `docs/phase_3/vinyl-recognition.md` publishes the track | Matches are not guaranteed |

## How it fits together

```mermaid
flowchart LR
    SPOT["Spotify"] --> HA["Home Assistant"]
    JF["Jellyfin"] --> HA
    MA["Music Assistant"] --> HA
    VINYL["Vinyl recognizer"] -->|"MQTT"| HA
    HA --> NP["Now playing service - keeps the last ten and writes the vibe"]
    NP --> SCREEN["Display outside the office"]
```

A single "now playing" value chooses the active source, using the most recent play. A small container (`nowplaying`) keeps a short history in a local database and serves a simple web page. A Raspberry Pi or tablet in a kiosk browser shows the page.

## Two ways to keep the history

| Option | How it works | Pros | Cons |
|---|---|---|---|
| **A. Local (recommended)** | The `nowplaying` container records each play in a small local database | Private. Works with every source, including vinyl | You build and maintain it |
| B. Last.fm | Sources scrobble to Last.fm, and the display reads your recent tracks | Aggregates many sources, and gives tags | Your listening history goes to a cloud account |

## Today's vibe

Spotify closed its audio features and audio analysis endpoints (energy, mood and similar) to new apps on November 27, 2024, so you cannot rely on them. Other ways to write the vibe:

| Method | How it works | Notes |
|---|---|---|
| **Tag rules (start here)** | Count the genre and mood tags of the last ten songs (from MusicBrainz, Last.fm or your own file tags) and turn the top ones into a sentence | Simple, local after the lookup, and predictable |
| Local audio analysis | A tool such as Essentia analyzes your own music files for tempo and mood | Works only for files you own, not Spotify streams or vinyl |
| Language model summary | A model writes the sentence from artists, titles and tags | A cloud model sends your listening to a third party, and a local model needs phase 4 hardware |

Example sentences, built from templates:

- "Today's vibe is mostly 90s alternative, a little mellow."
- "Today's vibe is upbeat, lots of electronic."
- "Today's vibe is a mix, no clear theme."

Rules to keep it useful: ignore skipped songs (play for at least 30 seconds), and show nothing when there are fewer than three songs.

## The display

| Option | Fit |
|---|---|
| Raspberry Pi with a small LCD, in a kiosk browser | Recommended. Easy to update, shows album art in color |
| An old tablet in kiosk mode | Cheap if you have one. Battery care needed (see `docs/phase_3/garden-sensors.md` notes on batteries) |
| E-ink | Low power and no glare, but slow refresh and limited color. Fine for text |
| Small ESP32 TFT | Compact and low power, but needs more building |

Placement: outside the office, at eye level, with a power outlet and a network cable or good Wi-Fi.

## Privacy

- The display shows what you listen to, so add a private mode and consider a schedule.
- With Option A, history stays on your server. Spotify and any recognition service still know what they serve.
- Keep API keys and tokens in the password manager and out of git.

## Checklist

- [ ] Decide the sources (Spotify, Jellyfin, Music Assistant, vinyl)
- [ ] Decide the history option (local or Last.fm)
- [ ] Build the `nowplaying` container and the web page
- [ ] Write the vibe rules, and test with a few days of history
- [ ] Choose and mount the display
- [ ] Add a private mode switch
- [ ] Test what the screen shows when nothing is playing and when a source fails
