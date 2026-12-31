# Homelab flow diagrams

Two diagrams: what you have working today, and how it fits into the full homelab plan. Green boxes in the second diagram are things you already have. Purple boxes are phase 2 additions, and amber boxes are phase 3. Everything else is phase 1.

## 1. Your flow today

You edit files in VS Code on your Windows PC and commit them to a local git repo. A push sends them to a private GitHub repo. A `.gitignore` keeps secrets out. You use Claude chat for questions and drafts, and Google Photos still holds your photos (assumed from your goal of replacing it).

```mermaid
flowchart LR
    subgraph PCBOX["Your Windows PC"]
        EDIT["VS Code - edit files"]
        REPO["Local git repo - homelab folder, branch main"]
        IGN[".gitignore - keeps secrets out"]
    end

    GH["GitHub - private homelab repo"]
    CLAUDE["Claude chat - free plan"]
    DOCS["Claude Docs - plan, household guide and more"]
    PHONE["Your phone"]
    GP["Google Photos - today's photo storage"]

    EDIT -->|"save and commit"| REPO
    IGN -.->|"blocks secrets.yaml, .env, keys"| REPO
    REPO -->|"git push"| GH
    EDIT -.->|"paste snippets, no secrets"| CLAUDE
    CLAUDE -.->|"answers and draft configs"| EDIT
    CLAUDE -->|"writes and updates"| DOCS
    PHONE -->|"auto backup"| GP
```

Key points:

- Your repo history lives in two places today: the local folder and GitHub.
- Nothing runs at home yet, so there is no server, no backup drive and no local photo storage.
- Claude chat has no direct connection to your files. Anything it sees, you paste in.

## 2. How it fits into the full plan

Once the server runs, Forgejo becomes the main home for your repo, and GitHub stays as the offsite mirror. Photos move from Google Photos to Immich on a data SSD in the mini PC. Jellyfin starts with your music (about 150 GB) on the same data SSD, and serves it to your TV and phones over the home network. Video, if it ever grows, goes on an external drive. Option A (one box) is the chosen design. Home Assistant talks to your sensors through the two USB radio sticks, and the UPS keeps the router and server running through short power cuts.

```mermaid
flowchart TB
    subgraph OUT["Outside your home"]
        NET["Internet via ISP modem"]
        GH["GitHub - private repo, offsite mirror"]
        CLOUD["Encrypted cloud backup - optional"]
    end

    subgraph HOME["Your home network"]
        UPS["UPS battery backup"]
        ROUTER["Router and Wi-Fi - hands DNS to Pi-hole"]

        subgraph SERVER["Proxmox server - one mini PC"]
            PIHOLE["Pi-hole - ad blocking"]
            HA["Home Assistant - smart home hub"]
            IMMICH["Immich - photos and video"]
            FORGEJO["Forgejo - git server"]
            UPTIME["Uptime Kuma - monitoring"]
            NTFY["ntfy - alerts"]
            HOMEPAGE["Start page and local names"]
            FILES["File share - Samba"]
            JELLYFIN["Jellyfin - movies, shows, music"]
            KIWIX["Kiwix - Wikipedia and maps"]
            MAGIC["MagicMirror - calendar, weather, news"]
            PAPERLESS["Paperless-ngx - documents"]
            DASH["Info dashboard - sports, news, feeds"]
            PROXY["Reverse proxy - local HTTPS"]
            READING["Audiobooks and ebooks"]
            HOUSEHOLD["Household apps - wiki, recipes, inventory, calendar"]
            SSD["NVMe SSD - Proxmox and VMs"]
            DATA["Data SSD 2 to 4 TB - photos and music"]
            MEDIA["External drive - video, added later if needed"]
            ZB["Zigbee stick"]
            ZW["Z-Wave stick"]
        end

        BACKUP["External hard drive - backups and offline copy"]
        PC["Windows PC - VS Code and Git"]
        PHONE["Phones with Immich app"]
        SENSORS["Zigbee and Z-Wave sensors"]
        TABLET["Control tablet"]
        TV["Samsung Smart TV"]
        MIRROR["Smart mirror - display and Pi"]
        LEAK["Govee leak sensors and gateway"]
        TREE["Christmas tree lights on a smart plug"]
        EXT["Exterior lights on outdoor plugs"]
        SOIL["Soil moisture sensors"]
        INFO["Info display"]
    end

    NET --- ROUTER
    ROUTER -->|"Ethernet cable"| SERVER
    ROUTER -->|"DNS lookups"| PIHOLE

    PC -->|"git push - main home"| FORGEJO
    FORGEJO -->|"automatic mirror"| GH
    PC ==>|"git push - works today"| GH

    PHONE -->|"auto-upload on home Wi-Fi only"| IMMICH
    IMMICH --> DATA
    JELLYFIN -->|"music"| DATA
    KIWIX -->|"serves Wikipedia and maps"| DATA
    MIRROR -->|"shows the page"| MAGIC
    MIRROR -.->|"can show"| DASH
    MAGIC -.->|"fetches web data"| NET
    DASH -.->|"data from the web"| NET
    LEAK -.->|"route to be decided"| HA
    HA -.->|"switches the plug on a schedule"| TREE
    HA -.->|"outdoor plugs, schedule"| EXT
    SOIL -.->|"radio, route to be decided"| HA
    UPTIME -.->|"alerts"| NTFY
    NTFY -.->|"push and email"| PHONE
    PC -->|"backs up to"| FILES
    FILES --> DATA
    PAPERLESS --> DATA
    READING --> DATA
    HOUSEHOLD --> DATA
    PROXY -.->|"local HTTPS"| HOMEPAGE
    DATA -.->|"offline library copy"| BACKUP
    TV -->|"stream over home network only"| JELLYFIN
    JELLYFIN --> MEDIA
    MEDIA -.->|"optional copy"| BACKUP

    SENSORS -.->|"radio"| ZB
    SENSORS -.->|"radio"| ZW
    ZB --> HA
    ZW --> HA
    TABLET -->|"dashboard"| HA
    INFO -->|"dashboard"| HA

    DATA -->|"backup copy"| BACKUP
    DATA -->|"encrypted copy"| CLOUD

    UPS -.->|"power"| NET
    UPS -.->|"power"| ROUTER
    UPS -.->|"power and shutdown signal"| SERVER
    PHONE -.->|"Tailscale when away - later, optional"| SERVER

    classDef have fill:#E1F5EE,stroke:#0F6E56,color:#04342C
    class PC,GH have
    classDef phase2 fill:#EEEDFE,stroke:#534AB7,color:#26215C
    class JELLYFIN,KIWIX,MAGIC,MIRROR,LEAK,MEDIA,TABLET,INFO,PAPERLESS,PROXY,READING,HOUSEHOLD phase2
    classDef phase3 fill:#FAEEDA,stroke:#854F0B,color:#412402
    class TREE,EXT,SOIL,DASH phase3
```

Legend:

- Solid arrow: data or network traffic.
- Thick arrow: the git push you can already do today.
- Dotted arrow: radio links, power and optional copies.
- Green boxes: things you already have set up.
- Purple boxes: phase 2 additions.
- Amber boxes: phase 3 additions.

## 3. What changes when the server arrives

| Area | Today | After the server |
|---|---|---|
| Main git home | GitHub | Forgejo on the server |
| GitHub's role | Primary copy | Offsite mirror |
| Photos | Google Photos | Immich on a data SSD in the mini PC, with a backup drive |
| Network gear | Rented eero | The eero stays. A spare EdgeRouter X and access point are a phase 2 option |
| Smart mirror | None | Phase 2. MagicMirror on the server, a Raspberry Pi and display behind a two-way mirror, data from the web |
| Water leak sensors | None | Phase 2. Govee sensors and gateway. Route into Home Assistant to be decided |
| Monitoring and alerts | None | Phase 1. Uptime Kuma, health alerts and a start page |
| Documents | Paper | Phase 2. Paperless-ngx, backed up like photos |
| Network speed | Not measured | Baseline in phase 1, tuning and re-tests in phase 2 |
| Info dashboard | None | Phase 3. Sports, news and interests from a parameters file, shown on the mirror or a tablet |
| Garden sensors | None | Phase 3. Soil moisture sensors for indoor and outdoor plants |
| Exterior lights | None | Phase 3. Outdoor-rated plugs switched by Home Assistant, hardware chosen after the move |
| Christmas tree | A plain plug and a manual switch | Phase 3. A smart plug switched by Home Assistant on a schedule |
| Remote access | None | None by design. If added later, Tailscale (no open ports) |
| Offline library | None | Kiwix on the server (English Wikipedia, maps for the US, Canada and ideally the world), with the offline copy on the external hard drive |
| Streaming services | Netflix, Hulu, HBO Max, Prime, Disney+, YouTube, YouTube TV, Paramount in their own apps | Unchanged. They stay separate from Jellyfin. Test them after the Pi-hole switch |
| Music | Spotify, plus about 150 GB of purchased files | Jellyfin on the data SSD, backed up to the external drive, local network only |
| Video | Not set up here | An external drive later, only if a library grows |
| Smart home | None | Home Assistant with Zigbee and Z-Wave sticks |
| Ad blocking | None | Pi-hole, set as your network's DNS |
| Power protection | None | UPS for the server, router and modem |
| Displays | None | A control tablet and an info display |
| Claude | Chat with copy and paste | Same, plus your configs already in git to paste from |

Moving to Forgejo is just adding a second remote to your existing repo and pushing. Your history comes with it.

## 4. Phase 3 and phase 4 additions

How the later phases connect to the core system. Amber boxes are phase 3, and red boxes are phase 4.

```mermaid
flowchart LR
    HA["Home Assistant"]
    IMMICH["Immich"]
    JF["Jellyfin"]
    DATA["Data SSD"]
    SPOT["Spotify"]

    subgraph P3["Phase 3"]
        TT["Record player"]
        VINYL["Vinyl recognizer"]
        NP["Now playing service"]
        SCREEN["Display outside the office"]
        MAS["Music Assistant"]
        SPEAKERS["Speakers in several rooms"]
        FRAME["Photo frame"]
        LIGHTS["Lighting scenes"]
        APPL["Appliance cycle alerts"]
        AIRQ["Air quality and weather"]
        GAME["Game server"]
    end

    subgraph P4["Phase 4"]
        OFFSITE["Offsite backup and redundancy"]
        WIRING["Structured wiring"]
        NETRB["Network rebuild"]
        CAMS["Local cameras"]
        EVSE["EV charger and energy"]
        ENTRY["Smart lock and doorbell"]
        VOICE["Local voice assistant"]
        POWER["Power resilience"]
        NASX["NAS and storage expansion"]
        LOCALAI["Local AI services"]
    end

    SPOT --> NP
    JF --> NP
    MAS --> NP
    HA --> NP
    TT --> VINYL
    VINYL -->|"MQTT"| HA
    NP --> SCREEN
    MAS --> SPEAKERS
    IMMICH --> FRAME
    HA --> LIGHTS
    HA --> APPL
    AIRQ --> HA

    DATA --> OFFSITE
    WIRING --> NETRB
    WIRING --> CAMS
    NETRB --> CAMS
    CAMS -.-> ENTRY
    HA --> EVSE
    HA --> VOICE
    MAS -.-> VOICE
    HA --> POWER
    OFFSITE -.-> NASX
    VOICE -.-> LOCALAI

    classDef phase3 fill:#FAEEDA,stroke:#854F0B,color:#412402
    classDef phase4 fill:#FAECE7,stroke:#993C1D,color:#4A1B0C
    class TT,VINYL,NP,SCREEN,MAS,SPEAKERS,FRAME,LIGHTS,APPL,AIRQ,GAME phase3
    class OFFSITE,WIRING,NETRB,CAMS,EVSE,ENTRY,VOICE,POWER,NASX,LOCALAI phase4
```

Details: `docs/phase_3/fun-projects.md`, `docs/phase_3/now-playing-display.md`, `docs/phase_3/vinyl-recognition.md` and `docs/phase_4/big-lifts.md`.

