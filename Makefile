COMPOSE_FILE := srcs/docker-compose.yml
ENV_FILE     := srcs/.env
DATA_PATH    := /home/$(USER)/data

GREEN  := \033[32m
RED    := \033[31m
RESET  := \033[0m

.DEFAULT_GOAL := help

.PHONY: help
help: ## Print this help message
	@echo "$(BLUE)Available Inception Targets:$(RESET)"
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  $(GREEN)%-15s$(RESET) %s\n", $$1, $$2}' $(MAKEFILE_LIST)

.PHONY: all
all: check-env setup-volumes up ## Build and start the entire Docker infrastructure (Background)

.PHONY: check-env
check-env: ## Verify that the .env file exists before proceeding
	@if [ ! -f $(ENV_FILE) ]; then \
		echo "$(RED)Error: $(ENV_FILE) not found! Cannot start infrastructure.$(RESET)"; \
		exit 1; \
	else \
		echo "$(GREEN)$(ENV_FILE) is found.$(RESET)"; \
	fi


.PHONY: setup-volumes
setup-volumes: ## Create the required host directories for persistent data
	@mkdir -p $(DATA_PATH)/mariadb
	@mkdir -p $(DATA_PATH)/wordpress
	@echo "$(GREEN)Volumes provisioned successfully at $(DATA_PATH)$(RESET)"

.PHONY: up
up: ## Start the containers
	@echo "$(GREEN)Starting Inception architecture...$(RESET)"
	docker-compose -f $(COMPOSE_FILE) up -d --build

.PHONY: down
down: ## Stop and remove containers and networks (keeps data)
	@echo "$(RED)Gracefully stopping containers...$(RESET)"
	docker-compose -f $(COMPOSE_FILE) down

.PHONY: clean
clean: ## Stop containers and wipe database/WP volumes (keeps images)
	@echo "$(RED)Cleaning containers and destroying volumes...$(RESET)"
	docker-compose -f $(COMPOSE_FILE) down -v

.PHONY: fclean
fclean: clean ## Nuclear option: wipe containers, volumes, images, and host data
	@echo "$(RED)Purging all Inception images and host data directories...$(RESET)"
	docker-compose -f $(COMPOSE_FILE) down -v --rmi all
	@sudo rm -rf $(DATA_PATH)

.PHONY: re
re: fclean all ## Fully rebuild the project from absolute scratch