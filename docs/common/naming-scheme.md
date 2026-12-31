# Naming scheme

Pick names once and keep them. Renaming entities later breaks dashboards and automations.

## Rules

- Lowercase, words separated by underscores: `living_room_temp_01`.
- Pattern: `<room>_<thing>_<number>`.
- The number starts at 01, even if there is only one, so a second one never forces a rename.
- No spaces, no capital letters, no dates in names.

## Rooms (edit this list)

`living_room`, `kitchen`, `bedroom`, `office`, `bathroom`, `garage`, `hallway`, `basement`, `outside`

## Things

| Thing | Name part | Example |
|---|---|---|
| Temperature and humidity sensor | `temp` | `office_temp_01` |
| Smart plug | `plug` | `kitchen_plug_01` |
| Door or window sensor | `door` or `window` | `garage_door_01` |
| Motion sensor | `motion` | `hallway_motion_01` |
| Light | `light` | `living_room_light_01` |
| Tablet or display | `tablet`, `display` | `kitchen_tablet_01` |
| Water leak sensor | `leak` | `basement_leak_01` |
| Smart mirror | `mirror` | `hallway_mirror_01` |
| Seasonal lights (the tree plug) | `tree` | `living_room_tree_01` |
| Exterior light zones | `lights` | `outside_lights_01` |
| Soil moisture sensor | `soil` | `kitchen_soil_01`, `garden_soil_01` |

## Home Assistant

- **Device name** uses the pattern above, such as `office_temp_01`. Home Assistant builds entity IDs from it, for example `sensor.office_temp_01_temperature`.
- **Areas** use the room list, with the same spelling in friendly form: "Living room".
- **Friendly names** can be plain English for dashboards: "Office temperature".

## Servers and VMs

| Item | Name |
|---|---|
| Proxmox host | `pve01` |
| Pi-hole container | `pihole` |
| Home Assistant VM | `homeassistant` |
| Immich VM | `immich` |
| Forgejo container | `forgejo` |
| Jellyfin container or VM | `jellyfin` |
| Kiwix container | `kiwix` |
| MagicMirror container | `magicmirror` |
| Uptime Kuma container | `uptimekuma` |
| ntfy container | `ntfy` |
| Start page container | `homepage` |
| File share container | `fileshare` |
| Paperless-ngx container | `paperless` |
| Reverse proxy container | `proxy` |
| Audiobookshelf container | `audiobookshelf` |
| Mealie container | `mealie` |
| Homebox container | `homebox` |
| Household wiki container | `wiki` |
| Radicale container | `radicale` |
| iperf3 and speed test container | `iperf3` |
| Feed reader container (info dashboard) | `freshrss` |
| Music Assistant | `musicassistant` |
| Photo frame service | `immichframe` |
| Now playing service | `nowplaying` |
| Record recognizer | `vinylid` |
| Game server | `minecraft` |
| Camera recorder (phase 4) | `frigate` |
| Backup server (phase 4) | `pbs` |
| Local AI service (phase 4) | `localai` |
| Test VM | `test-` plus a short label |

Proxmox IDs: 100s for infrastructure, 200s for apps, 900s for tests.

## Git

- Commit messages start with a verb: "Add office temp sensor", "Fix kitchen automation".
- One change per commit.
