# User Documentation

This document provides clear instructions on how to use and manage the fully expanded Inception stack.

## Services Provided
This infrastructure runs a secure, containerized web stack alongside several supplementary tools:
* **NGINX:** Acts as a reverse proxy and web server. It is the main entry point to the infrastructure via HTTPS.
* **WordPress:** A Content Management System (CMS) where the website is hosted, running alongside PHP-FPM.
* **MariaDB:** A relational database management system that securely stores the WordPress site data.
* **Redis:** Object cache for WordPress, significantly improving load times.
* **FTP Server:** Allows secure file transfer to remotely manage the WordPress files.
* **Static Website:** An additional lightweight showcase page written without PHP.
* **Adminer:** A graphical user interface for directly managing the MariaDB database.
* **Redis-Commander (Custom Service):** A user-friendly web interface to view, edit, and manage the Redis cache keys and data.

## Starting and Stopping the Project
* **To Start:** Run `make` or `make up` from the root directory. This will build the images and launch the containers in the background.
* **To Stop:** Run `make down` to stop and remove the containers safely without deleting the persistent data.

## Accessing the Services
1. Ensure your host machine's `/etc/hosts` file resolves `iboubkri.42.fr` to your local IP (`127.0.0.1`).
2. **Main Website:** Navigate to `https://iboubkri.42.fr`.
3. **WP Admin Panel:** Navigate to `https://iboubkri.42.fr/wp-admin`.
4. **Static Website:** Navigate to `https://iboubkri.42.fr/static-site` .
5. **Adminer:** Navigate to `https://iboubkri.42.fr/adminer`
6. **Redis-Commander:** Navigate to `https://iboubkri.42.fr/redis`.
7. **FTP Server:** Connect using an FTP client (like FileZilla) on port `21` using the credentials configured in your `.env`/secrets.

## Locating and Managing Credentials
All sensitive credentials (database passwords, FTP logins, admin passwords) are strictly managed via local files and must not be pushed to the repository.
* Check your local `srcs/.env` file for general environment variables.
* Look in the `secrets/` directory for secure passwords.
* Update these files locally if you need to change your access credentials before starting the project.

## Checking Service Status
To verify that the services are running correctly:
1. Run `docker ps` to see the list of active containers. You should see all base and bonus containers running.
2. If a container is missing or restarting, check its logs using `docker logs [container_name]`.