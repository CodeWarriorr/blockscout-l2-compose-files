# Makefile for managing Docker Compose setups

# Image based compose
run: 
	docker compose up -d 
logs:
	docker compose logs -f
restart:
	docker compose restart
down:
	docker compose down -v
stop:
	docker compose stop

# Build compose 
run-build:
	docker compose -f docker-compose.build.yml up -d
logs-build:
	docker compose -f docker-compose.build.yml logs -f
restart-build:
	docker compose -f docker-compose.build.yml restart
down-build:
	docker compose -f docker-compose.build.yml down -v
stop-build:
	docker compose -f docker-compose.build.yml stop

# Arkiv L2 chain management
chain-run:
	docker compose -f docker-compose.chain.yml up -d
chain-stop:
	docker compose -f docker-compose.chain.yml stop
chain-logs:
	docker compose -f docker-compose.chain.yml logs -f --tail=100
chain-clear:
	docker compose -f docker-compose.chain.yml down -v

# Submodule management
sub-deinit:
	git submodule deinit --all --force
sub-init:
	git submodule update --init --recursive
sub-update:
	git submodule update --remote --merge --recursive --force
sub-clear:
	git submodule foreach --recursive 'git reset --hard HEAD && git clean -fdx'