# Codespaces Environment Guide

This repository is a Minecraft Java Edition private-server template for GitHub Codespaces / VS Code Dev Containers. It uses Forge `1.16.5-36.2.42`.

## Purpose and scope

- Primary purpose: run a private Minecraft 1.16.5 Forge server in a Codespace.
- The server is not installed until the first successful `start.sh` execution.
- The repository template does not currently include any additional mod JARs; `server/mods/.gitkeep` is the only file under `server/mods/`.
- The EULA is already accepted by `server/eula.txt` (`eula=true`). Only retain this setting if the user/org is authorized to accept the Minecraft EULA.

## Repository layout

- `/workspaces/MCServer-Forge1.16.5/` - Git repository root.
- `README.md` - short project overview and links to startup instructions.
- `start.sh` - POSIX shell entrypoint that validates Java, installs Forge if needed, and starts the server and playit in `screen` sessions.
- `初回起動.txt` - Japanese quick-start instructions.
- `devcontainer.json` - active Codespaces Dev Container configuration.
- `.devcontainer/devcontainer.json` - duplicate Dev Container configuration for the same setup.
- `server/` - all Minecraft server files and runtime-generated content.
- `server/forge-1.16.5-36.2.42-installer.jar` - Forge server installer bundled in the repository.
- `server/mods/` - place compatible Minecraft 1.16.5 Forge mod JARs here.
- `server/server.properties` - main server network and gameplay configuration.
- `server/eula.txt` - Minecraft EULA acceptance.
- `server/ops.json`, `server/whitelist.json`, `server/banned-ips.json`, `server/banned-players.json` - server player/permission state.
- `server/logs/`, `server/world/`, `server/world_nether/`, `server/world_the_end/` - generated runtime data.

The repository may be dirty or contain untracked files. Do not assume that a file shown in the workspace is committed. Generated server directories and files are excluded through `.gitignore`, including world data, logs, libraries, cache, versions, crash reports, the installed Forge JAR, and installer logs.

## Codespaces / Dev Container configuration

- Base image: `mcr.microsoft.com/devcontainers/base:ubuntu`
- Java feature: Java `8`
- Java Maven/Gradle installation: disabled
- Post-create command: installs `screen` and the playit agent from its official Ubuntu/Debian package repository.
- Both Dev Container configuration files contain the same Java, `screen`, and playit setup.

After changing Dev Container configuration, rebuild the container/Codespace before relying on the new settings. Configure the Codespaces secret `PLAYIT_SECRET` with the secret key for the fixed playit agent, and grant access to each repository that should use it. This repository is under a personal account, so use a personal Codespaces secret here; organization-owned template copies can use an Organization secret. Never commit the secret.

## Current runtime

Verified in the current workspace:

- OS: Ubuntu 26.04
- Java: OpenJDK `1.8.0_514`
- CPUs visible to the environment: 2
- Memory: 8,132,860 KiB total (~7.75 GiB)
- `screen`: `/usr/bin/screen`
- Forge runtime JAR: not yet generated
- `server/libraries/`: not yet generated

The current machine has sufficient Java 8 and `screen` available. The current workspace has not been rebuilt with the playit package. The first `start.sh` run may still need network access to complete Forge installation and download dependencies.

## Starting the server

From the repository root:

```sh
chmod +x start.sh
./start.sh
```

`start.sh`:

1. Changes to `server/`.
2. Requires the `PLAYIT_SECRET` Codespaces secret, Java 8, `screen`, and `playitd`.
3. Looks for `server/forge-1.16.5-36.2.42.jar`.
4. If missing, runs `java -jar server/forge-1.16.5-36.2.42-installer.jar --installServer`.
5. Starts the playit agent in a detached GNU Screen session named `playit`.
6. Starts the server in a detached GNU Screen session named `minecraft`.
7. Uses `-Xms2G -Xmx6G`.
8. Starts in no-GUI mode.

The fixed playit tunnel must already target Minecraft Java TCP port `25565`. Only one Codespace using the shared agent secret should run at a time; the template cannot enforce this across Codespaces. Both sessions stop when the Codespace stops.

## Console and process management

- Attach to the running server:

  ```sh
  screen -r minecraft
  ```

- Detach from the attached console without stopping it:
  - press `Ctrl+A`, then `D`
- Stop the server gracefully from inside the console:

  ```text
  stop
  ```

- View playit agent status and logs in another terminal:

  ```sh
  screen -r playit
  ```

- Detach from the playit console with `Ctrl+A`, then `D`.
- Check whether a Screen session exists:

  ```sh
  screen -ls
  ```

- Do not repeatedly start `./start.sh` if the `minecraft` session is already running; attach and manage it instead.
- If a stale Screen session remains after a crash, inspect it before removing or recreating the session.

## Main server configuration

The defaults in `server/server.properties` include:

- Port: `25565`
- Maximum players: `20`
- View distance: `10`
- Game mode: `survival`
- Difficulty: `easy`
- PvP: enabled
- Whitelist: disabled
- Online mode: enabled
- Nether: enabled
- Structures: enabled
- World name: `world`
- MOTD: `A Minecraft Server`
- RCON: disabled
- Spawn protection: `16`

When changing configuration, edit `server/server.properties` and restart the server normally. Preserve key/version compatibility when installing mods or changing world-generation settings.

Because the playit address is public, enable the whitelist from the server console with `whitelist on` and add trusted players with `whitelist add <Minecraft username>`.

## Mods

Place only Minecraft `1.16.5` Forge-compatible mod JARs in `server/mods/`.

Before restarting:

1. Confirm that each mod supports Minecraft `1.16.5` and Forge `36.2.x`.
2. Resolve mutually conflicting mods or duplicate JARs.
3. Inspect server logs for startup errors.
4. Keep server and client mod sets compatible for multiplayer.

Do not place the Forge installer JAR itself in `server/mods/`; keep it at `server/forge-1.16.5-36.2.42-installer.jar`.

## Safe editing guidance for another AI

- Prefer small, targeted edits.
- Preserve Java 8 and Forge `1.16.5-36.2.42` compatibility unless the user explicitly requests an upgrade.
- Run `./start.sh` only after checking whether the `minecraft` Screen session is already active.
- Do not delete world, logs, player-state, or configuration files unless explicitly requested.
- Treat `server/world*`, `server/logs/`, `server/libraries/`, `server/versions/`, and `server/crash-reports/` as runtime data.
- Check `.gitignore` before adding generated server files to version control.
- The repository is about a Minecraft server, not a Java source-mod or Gradle project.
- For new automation or scripts, remain POSIX-shell-compatible unless adding a deliberate runtime dependency.
- After changes affecting startup or Java requirements, validate:

  ```sh
  java -version
  screen -ls
  sh -n start.sh
  ```
