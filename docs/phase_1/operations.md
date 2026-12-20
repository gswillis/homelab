# Phase 1 operations and monitoring

Last updated: 2026-12-11

These ten functions run alongside the core server. They were chosen from `docs/common/ideas.md` on 2026-12-11. They make the system reliable, secure and easy to live with. Do them after the core services in `docs/phase_1/server-day-checklist.md` work. Check the current documentation for each tool before installing, because settings change.

## 1. Uptime monitoring

- **What:** a small dashboard (Uptime Kuma is a common free choice) that checks Pi-hole, Home Assistant, Immich, Proxmox and the internet, and tells you when something stops.
- **Where:** a container named `uptimekuma`, with a reserved address.
- **Also useful:** a ping check to log internet outages. It helps when you change provider after the move.
- **Limit:** it cannot alert you if the server itself is off. Notice that from your phone or from a check run elsewhere.
- [ ] Create the container and add checks for each service and the internet
- [ ] Send its alerts through the route in section 2
- [ ] Turn the server off briefly and see what the household and the dashboard report

## 2. Alert routing

- **What:** one plan for how alerts reach you. Use more than one path for important alerts.
- **Paths:** the Home Assistant phone app, email, and optionally a self-hosted notification server such as ntfy (container `ntfy`).
- **Note:** phone push notifications use your phone's push service, so they are not fully local. On an iPhone, ntfy's instant delivery may go through its public relay. Check how that fits your local-first goal.
- **Alerts to route:** a service down, backup failed, drive warning, UPS on battery, a water leak, a freeze warning, a low battery.
- [ ] Decide the paths for each alert type, with a second path for the important ones
- [ ] Send a test alert down every path
- [ ] Write the plan in `docs/common/architecture.md` (D21)

## 3. Hardening baseline

- [ ] Turn on two-factor sign-in for the Proxmox web page
- [ ] Use SSH keys, and turn off password login on the server (`docs/common/ssh-setup.md`)
- [ ] Use a non-root admin user for daily work
- [ ] Turn on the Proxmox firewall, with a snapshot first so a wrong rule cannot lock you out
- [ ] Turn on automatic security updates for the containers and VMs
- [ ] Store every login in the password manager
- [ ] Confirm no port forwarding and UPnP off on the router

## 4. Drive and server health monitoring

- **What:** SMART checks for the SSDs and the hard drive, temperature alerts, and UPS events (on battery, battery low, back on mains).
- **Note:** SMART is a hint, not a guarantee. Drives can fail with no warning, so backups matter.
- [ ] Check SMART health in Proxmox and set up alerts
- [ ] Set temperature thresholds and alerts
- [ ] Route UPS events from NUT to the alert paths
- [ ] Review drive health monthly, with the update check

## 5. Backup retention, verification and a recovery kit

- **What:** scheduled backups with a retention rule (for example daily for a week, weekly for a month), automatic verification, a success or failure alert, and a quarterly restore test on your calendar.
- [ ] Schedule Proxmox backups of every VM to the external drive, with retention
- [ ] Verify the backups and alert on failure
- [ ] Restore one VM to a test VM each quarter
- [ ] Keep the external drive unplugged between runs
- [ ] Build the **recovery kit**: a printed sheet saying where the vault and keys are, how to restore, and who to call. Add a Proxmox installer USB stick, and a copy of the repo on the backup drive
- [ ] Tell one trusted person where the kit is

## 6. Config export to git

- **What:** a nightly export of the non-secret configuration into the repo: Home Assistant YAML, Pi-hole's settings export, and the Proxmox and container settings.
- **Risk:** secrets leaking into git. Export only what is safe and keep `secrets.yaml` out. Test with a private repo first.
- [ ] Write the export script and a git token with minimal rights
- [ ] Run it by hand, and review the diff for secrets
- [ ] Schedule it nightly
- [ ] Commit the script, not the tokens

## 7. File share and PC backup

- **What:** a network folder on the server (container `fileshare`, using Samba) that your Windows PC can use, plus automatic backup of your documents with Windows File History or a tool such as restic. It also makes a place for a scanner to drop files for the document archive in phase 2.
- **Note:** this adds data to protect. It is not a replacement for the three-copy rule for photos.
- [ ] Create the container and a share with a user and password
- [ ] Map it on the PC
- [ ] Turn on automatic PC backups and restore a test file
- [ ] Add the share to the backups

## 8. Local DNS names and a household start page

- **What:** friendly addresses such as `immich.home.arpa`, set in Pi-hole's local DNS list, plus a simple start page (Homepage is one option, container `homepage`) with links to every service. Use the reserved `home.arpa` name for home networks.
- **Note:** with the eero, devices reach Pi-hole through the eero, so test names from every device type.
- [ ] Add a local DNS entry for each service
- [ ] Create the start page and make it the browser home page on household devices
- [ ] Update `docs/common/household-guide.md` with the start page address

## 9. Home Assistant basics pack

- [ ] Presence detection with the Home Assistant app on each phone (test it before relying on it)
- [ ] A low-battery alert for every battery sensor
- [ ] An energy dashboard from the Wave Plug's power metering
- [ ] A "leaving" scene and a "goodnight" scene
- [ ] Choose the Zigbee channel before pairing (see `docs/phase_2/network-performance.md`)

## 10. Immich family setup

- [ ] Create an account for each person
- [ ] Turn on partner sharing and shared albums where wanted
- [ ] On each phone, upload on Wi-Fi only, and pick the folders to back up
- [ ] Agree a deletion rule, because deleting a photo can remove it for others who share the library
- [ ] Write the Google Takeout import steps, and do the import only after the backup drive exists

## Capacity check

These services are small, but they add up. Many small containers use around 100 to 700 MB of memory each. After phase 1, check Proxmox's memory use, and think about 32 GB of RAM if you add all of phase 2. See `docs/phase_2/extra-services.md`.

## See also

- `docs/common/sensor-plan.md` for how many sensors you will have, and so how many batteries to watch
- `docs/phase_2/water-sensors.md` for the leak alerts that use these alert paths
- `docs/common/ideas.md` for the reasoning behind each item
