# Variables
DC = docker compose
DJ = $(DC) exec web python manage.py

up:
	$(DC) up

up-build:
	$(DC) up --build

down:
	$(DC) down

logs:
	$(DC) logs -f

ps:
	$(DC) ps



migrate:
	$(DJ) migrate

makemigrations:
	$(DJ) makemigrations

superuser:
	$(DJ) createsuperuser

createapp:
	$(DJ) startapp $(APP)



shell:
	$(DJ) shell


bash:
	$(DC) exec web bash

