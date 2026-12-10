# SmartPlanner Feature Demos

These clips were re-recorded in the current Ink & Linen interface. The original GIFs were used only as storyboards and requirement references; no old UI frames are embedded.

## Recording setup

| Item | Value |
| --- | --- |
| Resolution | 720 x 405 |
| Palette | 64 colors, adaptive palette |
| Playback | Variable frame delay, approximately 5–16 seconds per clip |
| Pointer | Recorded synthetic pointer ring with click pulse |
| Audio | None |
| Data | Temporary demo events, removed after recording |
| Total size | Approximately 13 MB |

The clips are intentionally slower than the original recordings so that each action and its result remain visible.

The strong-reminder clip uses a deterministic heartbeat fixture so the modal remains inside the short recording window. The modal itself is the application's real reminder component.

## High-quality exports

The source recordings were captured at 1440 x 810. The inline GIFs on this page are the small 720 x 405 previews. For presentation and review use the files in [`hq/`](hq/):

- **WebP**: 1440 x 810, true colour, best visual quality, small files. Suitable for browsers and documentation.
- **HQ GIF**: 960 x 540, 128 colours, larger files. Suitable for PowerPoint and tools that do not support animated WebP.

| Clip | WebP 1440 | HQ GIF 960 |
| --- | --- | --- |
| Quick Add | [webp](hq/01-quick-add.webp) | [gif](hq/01-quick-add.gif) |
| Event types | [webp](hq/02-event-types.webp) | [gif](hq/02-event-types.gif) |
| Priority lanes | [webp](hq/03-priority-lanes.webp) | [gif](hq/03-priority-lanes.gif) |
| Conflict: apply | [webp](hq/04-conflict-apply.webp) | [gif](hq/04-conflict-apply.gif) |
| Conflict: keep | [webp](hq/05-conflict-confirm.webp) | [gif](hq/05-conflict-confirm.gif) |
| Drag reschedule | [webp](hq/06-drag-reschedule.webp) | [gif](hq/06-drag-reschedule.gif) |
| Week view | [webp](hq/07-week-view.webp) | [gif](hq/07-week-view.gif) |
| DDL countdown | [webp](hq/08-ddl-countdown.webp) | [gif](hq/08-ddl-countdown.gif) |
| Strong reminder | [webp](hq/09-strong-reminder.webp) | [gif](hq/09-strong-reminder.gif) |
| Weather-sensitive | [webp](hq/10-weather-sensitive.webp) | [gif](hq/10-weather-sensitive.gif) |
| Persistence | [webp](hq/11-persistence.webp) | [gif](hq/11-persistence.gif) |

The HQ exports are approximately 3.5 MB total as WebP and 26 MB total as GIF. The inline previews remain compressed to keep this document light.

## Requirement mapping

| Requirement | Clip | Length |
| --- | --- | --- |
| REQ-1.1 Natural-language input, draft, direct create | [01-quick-add.gif](demo/01-quick-add.gif) | 11.3 s |
| REQ-1.2 Five event types and detail labels | [02-event-types.gif](demo/02-event-types.gif) | 15.7 s |
| REQ-1.3 Priority lanes in the timeline | [03-priority-lanes.gif](demo/03-priority-lanes.gif) | 5.8 s |
| REQ-1.4 Conflict detection and apply a suggestion | [04-conflict-apply.gif](demo/04-conflict-apply.gif) | 12.8 s |
| REQ-1.4 Conflict detection and keep the current plan | [05-conflict-confirm.gif](demo/05-conflict-confirm.gif) | 11.0 s |
| REQ-2.1 Drag an event to reschedule | [06-drag-reschedule.gif](demo/06-drag-reschedule.gif) | 4.9 s |
| REQ-2.2 Week view, multi-day event and weather | [07-week-view.gif](demo/07-week-view.gif) | 6.5 s |
| REQ-3.1 DDL card and countdown | [08-ddl-countdown.gif](demo/08-ddl-countdown.gif) | 4.9 s |
| REQ-3.1 Strong reminder and snooze | [09-strong-reminder.gif](demo/09-strong-reminder.gif) | 4.1 s |
| REQ-4.1 Weather-sensitive event and lookahead | [10-weather-sensitive.gif](demo/10-weather-sensitive.gif) | 14.4 s |
| REQ-4.3 Persistence after refresh | [11-persistence.gif](demo/11-persistence.gif) | 6.1 s |

## Clips

### Quick Add

<img src="demo/01-quick-add.gif" width="720" alt="Quick Add">

### Event types

<img src="demo/02-event-types.gif" width="720" alt="Event types">

### Priority lanes

<img src="demo/03-priority-lanes.gif" width="720" alt="Priority lanes">

### Conflict: apply a suggestion

<img src="demo/04-conflict-apply.gif" width="720" alt="Conflict apply">

### Conflict: keep the current plan

<img src="demo/05-conflict-confirm.gif" width="720" alt="Conflict confirm">

### Drag to reschedule

<img src="demo/06-drag-reschedule.gif" width="720" alt="Drag reschedule">

### Week view

<img src="demo/07-week-view.gif" width="720" alt="Week view">

### DDL countdown

<img src="demo/08-ddl-countdown.gif" width="720" alt="DDL countdown">

### Strong reminder

<img src="demo/09-strong-reminder.gif" width="720" alt="Strong reminder">

### Weather-sensitive event

<img src="demo/10-weather-sensitive.gif" width="720" alt="Weather-sensitive event">

### Persistence after refresh

<img src="demo/11-persistence.gif" width="720" alt="Persistence after refresh">
