# User Documentation

## Stack Services
This infrastructure provides a complete WordPress web hosting environment consisting of three main services:

1.  **NGINX:** The entry point to the infrastructure. It acts as a secure web server handling TLSv1.2/1.3 connections on port 443.
2.  **WordPress + PHP-FPM:** The content management system where the website lives. It processes PHP requests.
3.  **MariaDB:** The database server that stores all WordPress content and user data.

## Starting and Stopping the Project
The project is managed via a Makefile located at the root of the directory.

* **Start:** To build and start the services, run:
    ```bash
    sudo make
    ```
* **Stop:** To stop the containers and remove the network, run:
    ```bash
    sudo make down
    ```
* **Clean:** To stop containers and remove images/volumes (reset), run:
    ```bash
    sudo make fclean
    ```

## Accessing the Website
Once the project is running (and assuming your `/etc/hosts` is configured):

* **Website:** Open your browser and navigate to `https://safuente.42.fr`.
    * *Note: You may encounter a security warning because the TLS certificate is self-signed. You must accept the risk to proceed.*
* **Administration Panel:** Navigate to `https://safuente.42.fr/wp-admin`.

## Managing Credentials
Credentials (database passwords, WordPress admin users) are not hardcoded in the source code for security reasons.

* **Location:** Credentials should be stored in the `.env` file located in `srcs/.env`.

* **Modification:** To change credentials, update the respective files before building the project. Note that changing database passwords on an existing volume requires manually resetting the volume.

## Checking Service Status
To verify that all services are running correctly:

1.  Run the following command in your terminal:
    ```bash
    sudo docker ps
    ```
2.  Ensure that three containers are listed (nginx, wordpress, mariadb) and their status is `Up`.
3.  If a container is restarting continuously, check the logs:
    ```bash
    sudo docker logs <container_name>
    ```
