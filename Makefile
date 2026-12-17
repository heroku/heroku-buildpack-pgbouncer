build: build-heroku-22 build-heroku-24 build-heroku-26

build-heroku-%:
	@echo "Building pgbouncer in Docker for heroku-$*..."
	@docker build --platform linux/amd64 --build-arg BASE_IMAGE=heroku/heroku:$*-build -t pgbouncer-build-heroku-$* -f Dockerfile.build .
	@docker run --platform linux/amd64 --user "$(shell id -u):$(shell id -g)" -v $(shell pwd):/buildpack --rm -it -e "STACK=heroku-$*" -w /buildpack pgbouncer-build-heroku-$* support/pgbouncer-build

shell:
	@echo "Opening heroku-24 shell..."
	@docker run --platform linux/amd64 -v $(shell pwd):/buildpack --rm -it -e "STACK=heroku-24" -e "PORT=5000" -w /buildpack heroku/heroku:24-build bash

bats:
	@bash -c "command -v brew >/dev/null && { command -v bats  >/dev/null || brew install bats-core || npm install -g bats; } "

test: 	bats
	test/run_all.sh