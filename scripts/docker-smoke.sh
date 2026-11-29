#!/usr/bin/env bash
set -euo pipefail

WEB_URL="${WEB_URL:-http://127.0.0.1:3001}"
API_URL="${API_URL:-http://127.0.0.1:8080}"

echo "Checking Java API..."
curl -fsS "$API_URL/actuator/health" >/dev/null
curl -fsS "$API_URL/api/overview" >/dev/null

echo "Checking web..."
curl -fsS "$WEB_URL" >/dev/null

echo "Checking CORS for $WEB_URL..."
curl -fsS -X OPTIONS "$API_URL/api/overview" \
  -H "Origin: $WEB_URL" \
  -H "Access-Control-Request-Method: GET" >/dev/null

echo "Docker Compose smoke checks passed."
