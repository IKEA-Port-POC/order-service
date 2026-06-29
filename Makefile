.PHONY: run build test lint migrate-up

run:
	go run ./cmd/server

build:
	CGO_ENABLED=0 go build -o bin/order-service ./cmd/server

test:
	go test ./... -v -race

lint:
	golangci-lint run

migrate-up:
	migrate -path migrations -database "$(DATABASE_URL)" up

migrate-down:
	migrate -path migrations -database "$(DATABASE_URL)" down
