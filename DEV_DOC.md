# Developer Documentation

## Environment Setup
To set up the development environment from scratch:

1.  **System Requirements:**
    * Linux VM (Debian/Ubuntu recommended).
    * Docker Engine & Docker Compose installed.
    * Make installed.

2.  **Domain Configuration:**
    Map the project domain to the local loopback address. Edit `/etc/hosts`:
    ```
    127.0.0.1 safuente.42.fr
    ```

3.  **Directory Structure:**
    Ensure the data directories exist on the host machine to allow volume persistence. The project expects:
    * `/home/safuente/data/wordpress`
    * `/home/safuente/data/mariadb`

4.  **Secrets & Configuration:**
    * Create a `.env` file in `srcs/` based on the `.env.example` (if provided) or project specifications.
    * Define necessary variables: `DOMAIN_NAME`, `MYSQL_USER`, `MYSQL_PASSWORD`, `MYSQL_ROOT_PASSWORD`, `WP_ADMIN_USER`, `WP_ADMIN_PASSWORD`, etc.

## Build and Launch
The project uses a `Makefile` to wrap Docker Compose commands.

* **Build & Run:**
    ```bash
    sudo make up
    # Builds images using docker-compose -f srcs/docker-compose.yml up -d --build
    ```
* **Rebuild Specific Service:**
    ```bash
    sudo docker-compose -f srcs/docker-compose.yml build <service_name>
    ```

## Container Management
Useful commands for developing and debugging:

* **Access Container Shell:**
    ```bash
    sudo docker exec -it <container_name> /bin/bash
    ```
* **View Logs:**
    ```bash
    sudo docker logs -f <container_name>
    ```
* **Inspect Network:**
    ```bash
    sudo docker network inspect <network_name>
    ```

## Data Persistence
Data is stored using Docker Volumes mapped to the host machine to ensure it survives container restarts and shutdowns.

* **WordPress Files:** stored in `/home/safuente/data/wordpress`.
* **Database Files:** stored in `/home/safuente/data/mariadb`.

If you need to perform a "factory reset" of the installation (e.g., to re-run the WordPress install script), you must delete these volumes or the contents of these directories on the host machine:
```bash
sudo make fclean
# Ensure the Makefile includes instructions to remove the contents of /home/safuente/data/
