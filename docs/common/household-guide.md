# Home system guide for everyone

Updated Dec 23, 2026

This is a small computer in our house that blocks ads, keeps our photos, and runs our smart sensors. Later it will also play our music and show our calendar on a mirror. You do not need to know anything technical to use it.

## What is it?

There is one small computer in our home. We call it the box. It runs quietly all day and does a few jobs for us. It sits next to the internet router and connects to it with a cable.

Everything stays inside our home. Nothing here can be reached from outside, so strangers cannot get in.

## Phases

- **Phase 1 is the basics:** ad blocking, photo storage and smart sensors. This comes first.
- **Phase 2 adds more:** our music, an offline copy of Wikipedia and maps, a smart mirror, water leak sensors, and a place for our scanned papers.
- **Phase 3 is fun things:** Christmas lights that switch on and off by themselves, a sports and news screen, and sensors that tell us when a plant needs water.
- **Phase 4 is big projects for the long term:** safer backups, cameras, car charging and a faster network. These are planned, not started.

Anything marked "later" in this guide is phase 2 or later.

## What the box does

| Job | In plain words | What you will notice |
| --- | --- | --- |
| Ad blocking | Stops many ads and trackers before they reach your phone, TV or computer | Fewer ads on websites and apps |
| Photo storage | Keeps our family photos and videos on a drive in our house instead of on Google | Your phone saves photos to our home drive |
| Smart sensors | Lets our door, window and motion sensors talk to one place | Sensors work together, even if the internet is down |
| Music (later) | Plays our own music files on the TV and phones | Our music at home, without a subscription |
| Water leak sensors (later) | Warn us if water starts leaking | An alert on our phones |
| Christmas tree and outdoor lights (later) | Switch the tree and outdoor lights on at dusk and off at night | The lights come on by themselves. You can still use the plugs manually |
| Now playing screen (later) | Shows what song is playing, including from the record player | A screen outside the office |
| Photo frame (later) | Shows our family photos on a screen | A slideshow in the house |
| Sports and news screen (later) | Shows our team scores and headlines on a screen | Live info, set up by the person in charge |
| Plant sensors (later) | Tell us when a plant needs water | An alert on our phones |

## What is inside and around the box

The box is not alone. A few other parts help it work. You do not need to touch any of them.

| Part | What it is | Why we have it |
| --- | --- | --- |
| The box | A small, quiet computer | It runs everything in this guide |
| System drive | A small, fast storage chip inside the box | It holds the programs that run the system |
| Data drive | A big, fast storage drive inside the box | It keeps our photos, videos and music |
| Backup drive | A hard drive that is plugged in only now and then | It holds spare copies, in case the data drive breaks |
| Online copy | A copy kept on the internet, scrambled so only we can read it | It protects our photos from fire or theft. We may add this later |
| Battery backup | A big battery the box plugs into | It keeps the box on for a short time if the power goes out |
| Two small radio sticks | Small plugs in the side of the box | They let the box talk to our sensors, which do not use Wi-Fi |
| Network cable | A cable from the box to the router | It connects the box to our home internet |

## The programs on the box

Programs are the jobs the box does. Each job has a name. You might hear these names, so here is what they mean.

| Name | What it does, in plain words |
| --- | --- |
| Proxmox | The base program. It keeps each job in its own space, so a problem in one job does not stop the others |
| Pi-hole | Blocks many ads. It also helps our devices find websites, so when the box is off, the internet seems broken |
| Home Assistant | The place where all our sensors connect and work together |
| Immich | Our photo program. It keeps your phone photos and lets you search them |
| Forgejo | Keeps our settings and notes safe, with a history, like an undo button for the system |
| Start page | One page with links to everything on the box |
| Monitoring | Watches the box and tells the person in charge if something stops |
| Jellyfin (later) | Our own streaming service for our music, and movies and shows if we get any |
| Kiwix (later) | Our own offline copy of Wikipedia and maps, which we can read at home without the internet |
| MagicMirror (later) | Builds the page for our smart mirror, which will show the time, calendar, weather and news |
| Paperless (later) | Keeps our scanned papers so we can search them |
| Household wiki (later) | One place for manuals, emergency steps and this guide |

The system is kept up to date by the person in charge, about once a month. You do not need to do anything.

## Where the settings and notes are kept

The box needs instructions to do its jobs. These are small text files. They say things like which sensors we have and what should happen when a door opens.

We keep these files in a safe folder that remembers every change. It works like an undo button for the whole system. If someone makes a mistake, the person in charge can go back to how things were before.

- The main copy is kept on the box, in the program called Forgejo.
- A second private copy is kept in a private online account that only the person in charge can open, so it is safe if the box breaks.
- Passwords and secret codes are never kept in this folder.
- You do not need to open or change any of it. Ask the person in charge if you are curious.

## Photos and videos

There is a photo app on your phone. It copies your new photos and videos to the drive in our house.

- **It only copies when you are at home on our Wi-Fi.** When you are out, the photos wait on your phone. They copy over when you walk back in.
- **Your photos stay in our house.** They are not stored on Google.
- **You can search your photos.** Try typing a person's name or something in the picture, like a dog or a beach.
- **Ask before deleting lots of photos at once.** It is easy to remove something by mistake.

## Music, movies and shows (later)

We will start by keeping our music on the box. Movies and TV shows may come later. A program called Jellyfin will show them on the TVs and phones in the house, a bit like our own streaming service.

- It only works at home, on our main Wi-Fi.
- Everyone gets their own Jellyfin login, which the person in charge sets up.
- If something will not play, check that the box is on first, then ask.
- Please do not delete files from the media folders. Ask first.

Our streaming apps, like Netflix, Hulu, Disney+, Prime, HBO Max, Paramount and YouTube, are separate. They keep working on the TV as before, and nothing from them goes onto the box. If one stops working after the ad blocking is switched on, tell the person in charge the name of the app.

## Water leak sensors (later)

Small sensors will sit near the water heater, washer and sinks. If one gets wet, it sends an alert to our phones and may sound an alarm.

- If you hear a leak alarm, check the spot and turn off the water if you can. Then tell the person in charge.
- Please do not move the sensors or take their batteries out.
- The person in charge tests them every month.

## The box and the little battery

The box is plugged into a battery backup. It keeps the box running for a short time if the power goes out, so nothing gets damaged.

- Please leave the box plugged in and switched on.
- Please do not unplug it to charge your phone or use the socket.
- Please keep dust and drinks away from it.

## If something stops working

| What you see | What to try |
| --- | --- |
| Wi-Fi shows connected, but no websites load on any device | Check that the box is switched on and plugged in. If it is off, tell the person in charge before turning it back on |
| The internet is slow or odd after a power cut | Wait five minutes. The box needs a little time to start again |
| One website or app will not load, but others work | Ad blocking can sometimes block a page by mistake. Tell the person in charge the name of the site |
| Photos are not copying from your phone | Check that you are on our home Wi-Fi, then open the photo app and wait a minute |
| A sensor seems wrong or dead | Tell the person in charge. It may just need a new battery |

## Please do not

- Do not unplug the box, the router, or the battery backup.
- Do not press buttons on the box or hold the power button down.
- Do not plug other things into the box.
- Do not share our Wi-Fi password with visitors. Ask for the guest Wi-Fi instead.

## Who to ask

If anything seems wrong, ask the person in charge of the system. Write their name here: ______________

If you are not sure, it is always fine to ask. You cannot get into trouble for asking.
