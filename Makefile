goose:
	go install github.com/pressly/goose/v3/cmd/goose@latest

test:
	docker run --name=test -e POSTGRES_PASSWORD='qwerty' -e POSTGRES_DB='subscriptions' -p 5432:5432 -d --rm postgres:17.4-alpine

db-it:
	docker exec -it test /bin/bash

migrate:
	goose postgres "user=postgres password=qwerty dbname=subscriptions sslmode=disable" -dir ./migrations up

