*This project has been created as part of the 42 curriculum by safuente.*

# Inception

## Description
This project aims to broaden knowledge of system administration by using Docker to set up a specific infrastructure. The goal is to virtualize several Docker images to create a personal virtual machine environment. The infrastructure consists of specific services (NGINX, WordPress, MariaDB) running in dedicated containers, managed by Docker Compose, and adhering to strict network and security rules.

## Instructions

### Prerequisites
* Docker
* Docker Compose
* Make

### Installation and Execution
1.  Clone this repository.
2.  Ensure you are on a Virtual Machine (as per project requirements).
3.  Configure your host machine to redirect the domain to your local IP. Add the following line to your `/etc/hosts` file:
    ```
    127.0.0.1 safuente.42.fr
    ```
4.  Navigate to the root of the repository.
5.  Run the project using the Makefile:
    ```bash
    sudo make
    ```
    This command will build the Docker images and start the containers defined in `srcs/docker-compose.yml`.

## Resources

### References
* [Docker Documentation](https://docs.docker.com/)
* [Docker Compose Documentation](https://docs.docker.com/compose/)
* [NGINX Documentation](https://nginx.org/en/docs/)
* [WordPress Docker Official Image](https://hub.docker.com/_/wordpress)
* [MariaDB Documentation](https://mariadb.com/docs)

### AI Usage
* **Documentation & Concepts:** AI was used mostly to clarify some concepts, such as secrets and the use of .env.
* **Debugging:** AI assisted in troubleshooting some problems when trying to make the containers work together via ports.
* **Scripting:** AI provided examples for writing efficient Dockerfiles for Debian base images.

## Project Description

### Docker & Infrastructure
This project uses Docker to containerize services, ensuring consistency across various environments. The configuration requires custom Dockerfiles for each service (Alpine or Debian based), managed via a `docker-compose.yml` file.

### Design Choices & Comparisons

#### Virtual Machines vs Docker
* **Virtual Machines (VMs):** Virtualize the entire hardware stack, including the kernel. They are heavier, require more resources, and have slower boot times. Each VM runs a full OS.
* **Docker:** Uses containerization to share the host OS kernel. Containers are lightweight, start almost instantly, and isolate applications at the process level rather than the hardware level.

#### Secrets vs Environment Variables
* **Environment Variables:** Useful for non-sensitive configuration settings (e.g., domain names, paths). However, they can be insecure for passwords as they may be visible in process listings or logs.
* **Secrets:** Docker Secrets are designed specifically for sensitive data (passwords, keys). They are encrypted at rest and mounted into the container as files (usually in `/run/secrets/`), ensuring they are not exposed as environment variables.

#### Docker Network vs Host Network
* **Host Network:** The container shares the host’s networking namespace. It offers higher performance but reduces isolation, as port conflicts can occur easily between the host and containers.
* **Docker Network:** Creates an isolated network (bridge) for containers. This allows containers to communicate with each other using internal DNS names (service names) while only exposing specific ports to the outside world, providing better security and organization.

#### Docker Volumes vs Bind Mounts
* **Bind Mounts:** Mount a specific file or directory from the host machine into the container. They rely on the host's specific filesystem structure, which can reduce portability.
* **Docker Volumes:** Managed completely by Docker (stored in a part of the host filesystem owned by Docker). They are easier to back up, migrate, and manage via Docker CLI commands. They are the preferred mechanism for persisting data in Docker.
