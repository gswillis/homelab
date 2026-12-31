# Recognizing records on a dumb record player

Last updated: 2026-12-26

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

You have a record player with no smarts. The aim is to identify the song that is playing, so the now playing display (`docs/phase_3/now-playing-display.md`) can show it. Facts come from December 2026 searches, so check each project's current page before building.

## The short answer

There is no fully local "Shazam" that recognizes any song. The audio is fingerprinted on your own hardware, but identifying the song means matching the fingerprint against an online database such as Shazam's, ACRCloud's or AcoustID's. The projects below say that the fingerprint, not the audio, goes out. A truly offline setup only recognizes records you have fingerprinted yourself first.

## Options

| Option | How it works | Local or online | Notes |
|---|---|---|---|
| **A. Vinyl Listener (a Home Assistant app)** | Watches for silence between tracks, tries Shazam first, then ACRCloud as a fallback, and finds album art | Fingerprints go to online services. ACRCloud's free tier is about 100 calls a day | Publishes to Home Assistant over MQTT, and can scrobble to Last.fm |
| B. Spindle | Uses AcoustID and ShazamIO, adds Spotify metadata, and can scrobble to Last.fm | Online lookups | A Raspberry Pi build. Its hardware recipe is turntable, an RCA Y-splitter, a USB audio adapter and the Pi |
| C. Vinyl Recognizer for Music Assistant | A community provider that shows what is playing in Music Assistant, with Discogs or AudD as optional extras | Shazam receives a fingerprint, not audio | In beta |
| D. Album first (the Vinyl Streamer approach) | You identify each record once, store local fingerprints with Chromaprint, and match against your own list | Mostly local after setup | More work per record. The maintainer says fingerprinting vinyl directly is unreliable, because the reference fingerprints come from digital masters |
| E. NFC tags on record sleeves | Tap your phone on the sleeve and Home Assistant sets the album as now playing | Fully local | Needs NFC support on your phone. Accurate, but manual |

**Leaning:** start with Option A if you want automatic results, and add Option E as a reliable fallback for records it misses. Option D suits a collection you want to catalog.

## Hardware

- **Line feed beats a microphone.** Take a line-level audio signal from the record player or its preamp, and split it with an RCA Y-splitter so your speakers keep working. Feed the other leg into a USB audio adapter on a Raspberry Pi or the server.
- **Check the phono stage.** A turntable's cartridge signal is far too weak for a line input. You need a phono preamp, either built into the turntable or your amplifier. Check your record player.
- **A microphone near the speaker** is the simplest start. It picks up room noise and gives worse matches.
- **Software location:** the Home Assistant app route runs on the server. The Pi route runs near the turntable.

## What to expect

- Misses and wrong matches are normal: scratches, surface noise, remastered or rare pressings, live albums and the gaps between tracks.
- Side changes need a few seconds of music before a match.
- Give the display an "unknown record" state, and a manual override.

## Privacy and limits

- Online services see a fingerprint, so check each service's terms, and keep API keys in the password manager.
- Free tiers have daily limits, so the software should only try when the music has changed.
- Home Assistant and the phone apps do not need remote access for this.

## Checklist

- [ ] Identify your record player model, and whether it has a built-in phono preamp
- [ ] Choose the option (A for automatic, with E as a fallback)
- [ ] Buy a USB audio adapter and an RCA Y-splitter, if you use a line feed
- [ ] Set up the recognizer and publish to Home Assistant (MQTT)
- [ ] Test with several records, and note the misses
- [ ] Connect the result to `docs/phase_3/now-playing-display.md`
- [ ] Add NFC tags to the records it misses, if wanted
