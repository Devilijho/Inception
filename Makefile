NAME = inception
DOCKER_COMPOSE = ./srcs/docker-compose.yml

DATA_PATH = /home/safuente/data

all: up

up:
	@mkdir -p $(DATA_PATH)/wordpress
	@mkdir -p $(DATA_PATH)/mariadb
	@docker compose -f $(DOCKER_COMPOSE) up -d --build

down:
	@docker compose -f $(DOCKER_COMPOSE) down

stop:
	@docker compose -f $(DOCKER_COMPOSE) stop

start:
	@docker compose -f $(DOCKER_COMPOSE) start

clean: down
	@docker system prune -af
	@docker volume rm $$(docker volume ls -q) 2>/dev/null || true

fclean: clean
	@sudo rm -rf $(DATA_PATH)

re: clean up

.PHONY: all up down stop start clean fclean re
