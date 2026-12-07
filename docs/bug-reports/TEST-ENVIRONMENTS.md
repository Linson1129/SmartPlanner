# Test Environments

## Build under test

| Item | Value |
| --- | --- |
| Baseline commit | `5ba6b5c` |
| Web | SmartPlanner 0.1.0 |
| Mobile | SmartPlanner Mobile 0.5.0+5 |
| Java API | Spring Boot 3.5.16 / Java 21 |
| Scheduling engine | FastAPI 0.115.12 / Python 3.13 |
| Database | MySQL 9.7 local instance |

## Web environment

| Item | Value |
| --- | --- |
| Operating system | macOS 26.6.2 |
| Browser | Chrome stable |
| Web origin | http://127.0.0.1:3001 |
| API origin | http://127.0.0.1:8080 |
| Viewport | 1600 x 1000 and 390 x 844 |
| Locale | zh-CN |
| Time zone | Asia/Shanghai |

## Mobile environment

| Item | Value |
| --- | --- |
| Flutter | 3.50.1 stable |
| Dart | 3.14.0 |
| Target viewport | 390 x 844 |
| Build mode | Debug and widget-test renderer |
| API base | http://127.0.0.1:8080 |
| State | Seeded profile and event data |

## Test data

- Profile: `JinHeng`, expected finish time 22:00.
- Demo events include normal, important, casual, container and goal records.
- Weather provider: Open-Meteo, province/city catalog loaded from the API.
- Quick Add inputs are entered in Chinese.

## Environment notes

- Weather requests depend on external network access to Open-Meteo.
- The Compose stack is documented separately in `docs/DOCKER.md`.
- Dates and times in the reports refer to the Asia/Shanghai time zone.
