*This project has been created as part of the 42 curriculum by iboubkri.*

## Description
Inception is a System Administration project that requires setting up a small Docker-based infrastructure. The goal is to deploy a LEMP stack (NGINX, WordPress + php-fpm, and MariaDB) running inside separate, dedicated Docker containers, orchestrated with Docker Compose.

### Bonus Features Included
This infrastructure has been expanded to include the complete bonus requirements, with each service running in its own dedicated container:
* **Redis Cache:** Configured to work with WordPress to properly manage object caching.
* **FTP Server:** Points directly to the WordPress volume, allowing for remote file management.
* **Static Website:** A simple, non-PHP showcase/resume site.
* **Adminer:** A lightweight database management interface for MariaDB.
* **Redis-Commander:** A web management tool for Redis, integrated as the custom service of choice.

### Technical Comparisons
* **Virtual Machines vs Docker:** Virtual Machines virtualize the entire hardware layer and require a full guest OS, making them heavy and resource-intensive. Docker virtualizes at the OS level, sharing the host kernel, which makes containers much more lightweight, faster to start, and less resource-heavy.
* **Secrets vs Environment Variables:** Environment variables are useful for general configuration but can be exposed through command-line inspection or logs. Docker Secrets provide a more secure mechanism for sensitive data (like passwords or API keys), keeping them encrypted and mounted in memory (tmpfs) only inside the containers that need them.
* **Docker Network vs Host Network:** Using the host network removes network isolation, exposing all container ports directly on the host interface. A Docker network creates a secure, isolated bridge where containers can communicate with each other using DNS names, exposing only explicitly defined ports (e.g., 443 for NGINX) to the outside world.
* **Docker Volumes vs Bind Mounts:** Bind mounts rely on the host machine's specific directory structure and file paths. Docker Volumes are managed entirely by Docker, making them easier to back up, migrate, and isolate from the host's underlying OS filesystem, ensuring better persistent storage management.

## Instructions
1. Ensure Docker and Docker Compose are installed on your machine.
2. Set up the necessary directories for volumes (e.g., `/home/[login]/data/mariadb` and `/home/[login]/data/wordpress`).
3. Place your `.env` file and configure secrets in the `secrets/` directory.
4. Run `make` at the root of the repository to build and start the infrastructure.
5. To stop the project, run `make down`.

## Resources
* [Docker Documentation](https://docs.docker.com/)
* [NGINX Documentation](https://nginx.org/en/docs/)
* [MariaDB Documentation](https://mariadb.com/kb/en/documentation/)
* [Redis Documentation](https://redis.io/docs/)
* [Redis-Commander GitHub](https://github.com/joeferner/redis-commander)
* **AI Usage:** AI tools were used to clarify Docker network concepts, compare volume types, and help structure the documentation files. AI was not used to directly generate the core configuration files without understanding.