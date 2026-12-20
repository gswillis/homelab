# Live info dashboard: sports, news and your interests

Part of phase 3. Checklist: `docs/phase_3/phase-3-checklist.md`.

Last updated: 2026-12-17

**Phase 3.** A dashboard that pulls in live scores, news and other info matched to your interests, driven by a set of parameters you keep in a file. It builds on a working phase 1 server, and it pairs well with the smart mirror from phase 2. You own no hardware for it yet. Source details come from December 2026 searches, and data sources change, so check each one's current terms before relying on it.

## What it would look like

- A screen (the smart mirror, the information display, a tablet or a Home Assistant dashboard) shows your team's score and next game, a short list of headlines on topics you care about, and other info such as weather.
- You change what it shows by editing one file of parameters, not by redesigning the screen.
- During a game it refreshes more often. At other times it refreshes slowly.
- Each person can have a profile with their own teams and topics.

## How it works

1. **Parameters:** a file in the repo lists your interests (see the example below). It holds no secrets.
2. **Collectors on the server:** Home Assistant pulls sports data, and a small feed reader container pulls and filters news.
3. **Display:** MagicMirror, a Home Assistant dashboard or a tablet shows the result.

## Data sources

| Info | Source | Notes |
|---|---|---|
| Live sports scores | The community TeamTracker integration for Home Assistant (installed through HACS), with the TeamTracker card | It uses ESPN's scoreboard endpoints and covers pro, college and international leagues such as NBA, NFL, NHL, MLB, MLS, soccer, golf, tennis, MMA and racing. These ESPN endpoints are not an official, supported public API, so they can change or break. A separate community Sports Ticker integration also uses ESPN data |
| News | RSS or Atom feeds from outlets you choose | RSS is the most local-friendly and stable option. MagicMirror's news module reads RSS, and a self-hosted feed reader such as FreshRSS or Miniflux (container `freshrss`) can filter by keyword |
| Weather and calendar | Already in the mirror plan | Reuse them |
| Other info | Stock quotes, air quality, events and similar | Optional. Free APIs have rate limits and need keys, so check each one |

## Parameters file (example)

This is a placeholder layout. It belongs in the repo as `interests.example.yaml`, with the real file kept private if it is personal.

```yaml
profiles:
  - name: household
    sports:
      - league: NHL
        team: TEAM_ABBREVIATION
      - league: MLB
        team: TEAM_ABBREVIATION
    news_feeds:
      - name: Example outlet
        url: https://example.com/feed.xml
    include_keywords: ["home automation", "open source"]
    exclude_keywords: ["sponsored"]
    refresh:
      news_minutes: 30
      scores_seconds_during_game: 60
      scores_minutes_otherwise: 15
    quiet_hours: "23:00-06:00"
```

## Features worth building

- **Game day mode:** refresh scores quickly while your team plays, and slowly otherwise.
- **Final score notification** through the alert paths in `docs/phase_1/operations.md`.
- **Morning digest:** a short headline list at a set time.
- **Per-person profiles:** different feeds and teams for different people.
- **Quiet hours:** the screen shows only the clock overnight.

## Rules for using data

- Prefer RSS and official APIs. Avoid scraping pages.
- Respect each source's terms and rate limits, and cache results instead of asking every few seconds.
- Do not republish paywalled content. Link to it.
- Keep API keys in the password manager and in a secrets file that is not committed.
- Expect to fix a broken source from time to time, because unofficial endpoints change.

## Where it is displayed

| Display | Fit |
|---|---|
| Smart mirror | Good for a few lines of scores and headlines. Keep it uncluttered |
| Information display | Good for a compact scoreboard |
| Home Assistant dashboard on a tablet | Easiest to start, and the TeamTracker card is made for it |
| Samsung TV browser | Possible but not planned. The TV is for watching |

## Risks

- **Source changes:** unofficial endpoints can break without notice.
- **Overload:** too many feeds make an unreadable screen. Start with a few.
- **Internet needed:** the data comes from the web. If the internet is down, the screen shows the last data.
- **Memory:** a feed reader is small, but check Proxmox's memory after adding it.

## Checklist

- [ ] Write down your interests: teams, leagues, topics, outlets and keywords
- [ ] Choose the display (mirror, information display or tablet)
- [ ] Install TeamTracker through HACS and add the teams
- [ ] Create the `freshrss` container and add the feeds and filters
- [ ] Build the dashboard and the game day refresh rule
- [ ] Keep the parameters example in the repo, and secrets out of it
- [ ] Test a source failure and see what the screen shows
