# Order Service

A high-performance order processing microservice built with Go. Handles order creation, status management, and event publishing.

## Overview

This service manages the full order lifecycle — from placement through fulfillment. It exposes a REST API for order operations and publishes domain events to Kafka for downstream consumers.

## Tech Stack

- **Language:** Go 1.22
- **Router:** chi v5
- **Database:** PostgreSQL 16
- **Messaging:** Apache Kafka
- **Migrations:** golang-migrate
- **Container:** Docker (multi-stage build)

## Architecture

```
                          ┌──────────────┐
┌──────────┐  HTTP/JSON   │              │  Events     ┌─────────┐
│  Client  │─────────────▶│ Order Service│────────────▶│  Kafka  │
└──────────┘              │              │             └─────────┘
                          └──────┬───────┘
                                 │ SQL
                                 ▼
                          ┌──────────────┐
                          │  PostgreSQL  │
                          └──────────────┘
```

## Getting Started

### Prerequisites

- Go 1.22+
- Docker & Docker Compose

### Run locally

```bash
# Start dependencies
docker compose up -d

# Run migrations
make migrate-up

# Start the service
make run
```

### Run tests

```bash
make test
```

## Configuration

Environment variables:

| Variable | Default | Description |
|----------|---------|-------------|
| `PORT` | `8081` | HTTP server port |
| `DATABASE_URL` | `postgres://orders:orders@localhost:5432/orders?sslmode=disable` | PostgreSQL connection string |
| `KAFKA_BROKERS` | `localhost:9092` | Kafka broker addresses |
| `KAFKA_TOPIC` | `order.events` | Topic for order events |
| `LOG_LEVEL` | `info` | Log level (debug, info, warn, error) |

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| POST | `/api/v1/orders` | Create a new order |
| GET | `/api/v1/orders/{id}` | Get order by ID |
| GET | `/api/v1/orders` | List orders (with filters) |
| PATCH | `/api/v1/orders/{id}/status` | Update order status |
| GET | `/health` | Health check |
| GET | `/ready` | Readiness probe |

## Team

- **Owning Team:** Order Management
- **Slack:** #team-order-mgmt
