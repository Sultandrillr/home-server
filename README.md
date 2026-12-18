# Home Server

My self-hosted home server: a Dell OptiPlex 7050 running Arch Linux. It streams media with Jellyfin, hosts a modded Minecraft server for my friends, and I manage it remotely over Tailscale without exposing SSH to the internet.

Everything here was pulled from the live server. Passwords, keys, IPs and emails are replaced with placeholders such as `<redacted>`.

## Services

| Container | Image | Published ports |
|---|---|---|
| my-own-alexa-api | ghcr.io/sultandrillr/my-own-alexa-api:latest | 0.0.0.0:3000->3000/tcp, [::]:3000->3000/tcp |
| postgres | postgres:18 | 127.0.0.1:5432->5432/tcp |
| mc-discord-bot | minecraft-discord-bot-mc-bot |  |
| mc | itzg/minecraft-server |  |
| flaresolverr | ghcr.io/flaresolverr/flaresolverr:latest | 0.0.0.0:8191->8191/tcp, [::]:8191->8191/tcp, 8192/tcp |
| qbittorrent | lscr.io/linuxserver/qbittorrent:latest |  |
| gluetun | qmcgaw/gluetun | 1080/tcp, 8000/tcp, 1080/udp, 8388/tcp, 8888/tcp, 8388/udp, 0.0.0.0:8080->8080/tcp, [::]:8080->8080/tcp |
| prowlarr | lscr.io/linuxserver/prowlarr:latest | 0.0.0.0:9696->9696/tcp, [::]:9696->9696/tcp |
| sonarr | lscr.io/linuxserver/sonarr:latest | 0.0.0.0:8989->8989/tcp, [::]:8989->8989/tcp |
| radarr | lscr.io/linuxserver/radarr:latest | 0.0.0.0:7878->7878/tcp, [::]:7878->7878/tcp |
| jellyseerr | fallenbagel/jellyseerr:latest | 0.0.0.0:5055->5055/tcp, [::]:5055->5055/tcp |
| nginx | lscr.io/linuxserver/nginx:latest | 0.0.0.0:80->80/tcp, [::]:80->80/tcp, 0.0.0.0:443->443/tcp, [::]:443->443/tcp |
| jellyfin | linuxserver/jellyfin | 0.0.0.0:7359->7359/udp, [::]:7359->7359/udp, 0.0.0.0:8096->8096/tcp, [::]:8096->8096/tcp, 8920/tcp |
| nice_wozniak | hello-world |  |

## Architecture

```mermaid
flowchart LR
  friends([Friends])
  me([Me, away from home])
  router[Home router]
  ts[Tailscale]
  subgraph server["Dell OptiPlex 7050 - Arch Linux"]
    ufw[UFW firewall]
    sshd[OpenSSH]
    subgraph docker[Docker]
      c_my_own_alexa_api[my-own-alexa-api]
      c_postgres[postgres]
      c_mc_discord_bot[mc-discord-bot]
      c_mc[mc]
      c_flaresolverr[flaresolverr]
      c_qbittorrent[qbittorrent]
      c_gluetun[gluetun]
      c_prowlarr[prowlarr]
      c_sonarr[sonarr]
      c_radarr[radarr]
      c_jellyseerr[jellyseerr]
      c_nginx[nginx]
      c_jellyfin[jellyfin]
      c_nice_wozniak[nice_wozniak]
    end
  end
  friends -->|game traffic| router -->|port forward| ufw
  me -->|encrypted tunnel| ts --> ufw
  ufw --> sshd
  ufw --> docker
```

## Security

- **SSH is not exposed to the internet.** Port 22 isn't forwarded on the router. I connect over Tailscale instead.
- **Least-privilege account for a friend.** A separate user can only run a forced-command script (start, stop, status and logs for the Minecraft server), with no general shell. See [ssh/](ssh/).
- **UFW firewall.** Default policy: deny (incoming), allow (outgoing), deny (routed). Allowed ports are in [firewall/ufw-status.txt](firewall/ufw-status.txt).

## Minecraft server

Modded NeoForge 1.21.1 server with 55 mods, running in Docker. The server's full config is in its own repo: [DND-serevr](https://github.com/Sultandrillr/DND-serevr). The mod list is in [minecraft/](minecraft/).

## What's in this repo

| Folder | Contents |
|---|---|
| [system/](system/) | Hardware, OS, installed packages, enabled services |
| [docker/](docker/) | Compose files (with .env values blanked), container list |
| [ssh/](ssh/) | SSH hardening and the restricted user setup |
| [firewall/](firewall/) | UFW rules and Tailscale |
| [systemd/](systemd/) | Custom services, timers and cron |
| [minecraft/](minecraft/) | Mod list and server.properties |

## Why I built it

<!-- TODO: 2-3 sentences in your own words. -->

## Problems I hit and how I fixed them

<!-- TODO: a few real ones, e.g. getting Docker media playback working on Arch, the WiFi driver, Minecraft auth issues. -->

## What I'd do differently

<!-- TODO: interviewers ask this one. -->
