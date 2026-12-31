# Phase 4: big lifts

Last updated: 2026-12-23

Phase 4 holds the large, long-term goals. Each one needs real money, wiring, an electrician or a second machine, so each will be subdivided and prioritized later. All ten candidates were included in the plan on 2026-12-26. Each is still to be subdivided and prioritized later. Staged checklists are in `docs/phase_4/big-lifts.md`, a summary checklist is in `docs/phase_4/phase-4-checklist.md`, and the ranked list and reasoning are in `docs/common/ideas-phase-3-4.md`.

## Candidates, in suggested priority order

| Rank | Included | Status |
|---|---|---|
| 1 | Offsite backup and redundancy | Included |
| 2 | Local camera recording (Frigate) | Included. Parked earlier as P2-2 |
| 3 | Smart EV charging and energy management | Included |
| 4 | Network rebuild (own router, access points, VLANs) | Included |
| 5 | Structured wiring | Included |
| 6 | Entry and access (smart lock, doorbell) | Included |
| 7 | Local voice assistant | Included. Parked earlier as P2-3 |
| 8 | Power resilience | Included |
| 9 | NAS and storage expansion | Included |
| 10 | Local AI services | Included |

## How dependencies line up

```mermaid
flowchart LR
    P1["Phase 1 core system"] --> BACKUP["Offsite backup and redundancy"]
    P1 --> WIRING["Structured wiring"]
    WIRING --> NET["Network rebuild"]
    WIRING --> CAM["Local cameras"]
    NET --> CAM
    P1 --> EV["Smart EV charging"]
    ENERGY["Energy monitoring - phase 2"] --> EV
    P1 --> VOICE["Local voice assistant"]
    MUSIC["Multi-room music - phase 3"] -.-> VOICE
    CAM -.-> ENTRY["Entry and access"]
    P1 --> POWER["Power resilience"]
    BACKUP -.-> NAS["NAS and storage expansion"]
```

## How each big lift will be subdivided

When you choose to start one, it becomes a small project with these stages:

1. **Research:** current options, costs and risks.
2. **Decision:** the choice, written as a decision record in `docs/common/architecture.md`.
3. **Budget:** what it costs, and where it fits against the ceiling.
4. **Prepare:** purchases, permissions, an electrician if needed.
5. **Install:** one step at a time, with a snapshot or backup first.
6. **Test:** drills and failure cases.
7. **Document:** update the docs, the diagram and the household guide.

## How to prioritize later

Score each candidate on:

- **Value:** what it protects or improves.
- **Cost and effort.**
- **Dependencies:** does it need wiring or another phase 4 item first?
- **Risk:** what happens if it goes wrong.
- **Timing:** does it depend on the move, a season or a purchase?

## Rules for phase 4

- Start nothing until phases 1 and 2 are stable.
- One big lift at a time.
- Take a backup and a snapshot before changing anything.
- Keep the household informed before any change that can cut the internet or power.
