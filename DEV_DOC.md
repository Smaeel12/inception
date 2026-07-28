# Developer Documentation

This guide covers the technical setup and architecture for developing and maintaining the full Inception project, including the bonus infrastructure.

## Setting Up the Environment
1. **Prerequisites:** Ensure you have a Virtual Machine running Debian or Alpine, with `docker` and `docker compose` installed.
2. **Configuration Files:** The project relies on `docker-compose.yml` located in `srcs/`. The base services are housed in `srcs/requirements/`, while the extra services are located in `srcs/requirements/bonus/` (redis, ftp, static_website, adminer, redis_commander). Each service has its own `Dockerfile`.
3. **Secrets & Env:** Create an `.env` file in `srcs/` (e.g., `DOMAIN_NAME=[login].42.fr`). Add any extra environment variables required for the FTP server or Redis-Commander authentication. Create a `secrets/` folder at the root with plain-text password files. Ensure these are added to `.gitignore`.
4. **Volume Directories:** Ensure the host directories for data persistence exist (e.g., `mkdir -p /home/[login]/data/wordpress` and `mkdir -p /home/[login]/data/mariadb`).

## Building and Launching
The `Makefile` at the root orchestrates the build process:
* `make` or `make all`: Calls `docker compose -f srcs/docker-compose.yml up -d --build`. This builds all Alpine/Debian-based images (including bonuses) and starts the network.
* The `docker-compose.yml` maps all custom Dockerfiles and sets up the isolated `inception` network, mapping additional ports as needed for the bonus services.

## Managing Containers and Volumes
* **View Logs:** `docker compose -f srcs/docker-compose.yml logs -f`
* **Execute Command inside Container:** `docker exec -it [container_name] /bin/bash` (or `/bin/sh` for Alpine).
* **Restart Services:** `docker compose -f srcs/docker-compose.yml restart`
* **Clean Up:** Run `make clean` or `make fclean` to remove containers, networks, and unused images. `fclean` should ideally also wipe out the volumes if a complete reset is needed (use with caution).

## Data Storage and Architecture
Data is persistent across container restarts and crashes.
* **WordPress Files:** Stored in a Docker named volume, physically mapped to `/home/[login]/data/wordpress`.
* **Database Records:** Stored in a Docker named volume, physically mapped to `/home/[login]/data/mariadb`.
* **Bonus Integrations:** 
    * **FTP** container mounts the exact same WordPress volume to allow direct file modification.
    * **Redis** operates entirely within the Docker network, utilizing internal ports (usually 6379) to communicate with the WordPress PHP-FPM container.
    * **Redis-Commander** connects to the Redis container via the internal Docker network DNS to provide the GUI.
