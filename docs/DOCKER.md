# Docker Compose

The Compose stack runs the full web application:

| Service | Container port | Host port |
| --- | --- | --- |
| Web | 3001 | 3001 |
| Java API | 8080 | 8080 |
| Python engine | 8000 | internal only |
| MySQL | 3306 | internal only |

## Requirements

- Docker Engine 24+
- Docker Compose v2

## Start

```bash
docker compose up --build
```

Open <http://localhost:3001>.

The first start creates the database, schema and demo data. MySQL data is stored in the `mysql_data` volume.

## Configuration

The browser connects to the Java API on the host, so the default web build uses:

```text
NEXT_PUBLIC_API_BASE_URL=http://localhost:8080
```

Override it when building for another host:

```bash
NEXT_PUBLIC_API_BASE_URL=http://192.168.1.20:8080 docker compose up --build
```

CORS in `docker-compose.yml` must include the web origin. The default is `http://localhost:3001` and `http://127.0.0.1:3001`; override `SMARTPLANNER_CORS_ORIGINS` for another host.

The Java API reads:

- `SMARTPLANNER_DB_URL`
- `SMARTPLANNER_DB_USERNAME`
- `SMARTPLANNER_DB_PASSWORD`
- `SMARTPLANNER_ENGINE_URL`
- `SMARTPLANNER_CORS_ORIGINS`

## Operations

```bash
# Follow logs
docker compose logs -f

# Stop containers, keep the database volume
docker compose down

# Stop and remove the database volume
docker compose down -v

# Rebuild after source changes
docker compose up --build
```

## Health

```bash
curl http://localhost:8080/actuator/health
curl http://localhost:3001
docker compose ps
./scripts/docker-smoke.sh
```

The Compose stack does not include the Flutter mobile app. It is built and tested separately with the Flutter SDK.
