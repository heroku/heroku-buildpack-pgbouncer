build: build-heroku-22 build-heroku-24 build-heroku-26

build-heroku-%:
	@echo "Building pgbouncer in Docker for heroku-$*..."
	@docker run --platform linux/amd64 --user root -v $(shell pwd):/buildpack --rm -it -e "STACK=heroku-$*" -w /buildpack heroku/heroku:$*-build support/pgbouncer-build

shell:
	@echo "Opening heroku-24 shell..."
	@docker run --platform linux/amd64 -v $(shell pwd):/buildpack --rm -it -e "STACK=heroku-24" -e "PORT=5000" -w /buildpack heroku/heroku:24-build bash
