# SmartPlanner UI and Color Reference

## Design name

Ink & Linen

A quiet editorial interface for a dense personal calendar. The visual system favors paper-like surfaces, a serif display face, a deep pine navigation rail, and one warm brick accent. It is intentionally restrained rather than decorative.

## UI sources

| Resource | Version | Usage | Link | License |
| --- | --- | --- | --- | --- |
| Material UI (MUI) | 9.5.0 | Tabs, buttons, chips, drawers, dialogs, fields, switches, alerts | https://mui.com/material-ui/ | MIT |
| Emotion | 11 | MUI style engine | https://emotion.sh/ | MIT |
| Lucide | 0.468.0 | Interface and weather icons | https://lucide.dev/ | ISC |
| Next.js | 15 | React application framework | https://nextjs.org/ | MIT |
| React | 19 | Component runtime | https://react.dev/ | MIT |
| date-fns | 4 | Date formatting and calendar math | https://date-fns.org/ | MIT |

The day, week, and month grids are custom React/CSS layouts. MUI does not provide a multi-column time-grid component, so MUI supplies the surrounding controls and the calendar canvas is purpose-built.

## Reference points

These links informed principles and proportions. No template, layout, illustration, or source code was copied.

| Reference | What it informed |
| --- | --- |
| https://m3.material.io/ | Component behavior, focus states, elevation discipline, adaptive layout |
| https://linear.app/ | Calm information density, crisp selected states, restrained accent usage |
| https://www.notion.com/product/calendar | Temporal hierarchy, quiet surfaces, compact event presentation |
| https://carbondesignsystem.com/ | Grid clarity, typography scale, data-heavy interface structure |
| https://www.refactoringui.com/ | Visual hierarchy, spacing, contrast, and limited color roles |
| https://www.typewolf.com/ | Editorial type pairing and restrained typographic scale |

## Brand mark

The brand mark is **The Brass Monogram**, an original steampunk SP construction:

- `S` is a toothed gear belt.
- `P` is a boiler pipe with a pressure-gauge bowl, valve wheel, and copper rivets.
- A 24-tooth outer ring frames the monogram.

Full concept, palette, assets, and references are documented in [LOGO.md](LOGO.md).

## Design rationale

1. The page background is warm linen instead of pure white. It reduces glare during long calendar sessions and separates the product from generic blue-on-white dashboards.
2. The navigation rail is deep pine. It provides a stable anchor without becoming a second accent color.
3. The date heading uses a serif display face. It becomes the visual anchor of each view while the dense timeline remains sans-serif.
4. Brick is the single action and urgency accent. Normal, casual, container, and goal events use separate muted hues so the timeline remains legible.
5. Shadows are shallow and directional. Cards use a border first and a shadow second.
6. Event bars keep a visible time edge. Completed goals are rendered as compact completion markers in the goal band, not as containers.

## Core palette

| Token | Value | Usage |
| --- | --- | --- |
| `--paper` | `#F2EFE7` | Page background |
| `--paper-deep` | `#E9E4D9` | Recessed background |
| `--surface` | `#FCFAF4` | Cards, dialogs, event panel |
| `--surface-soft` | `#F7F3E9` | Secondary surfaces and inputs |
| `--surface-raised` | `#FFFDF8` | Raised chips and compact menus |
| `--ink` | `#1C211D` | Primary text |
| `--ink-soft` | `#38423A` | Strong secondary text |
| `--muted` | `#6D7168` | Secondary text |
| `--muted-2` | `#969A90` | Disabled and tertiary text |
| `--line` | `#DDD7C9` | Borders |
| `--line-soft` | `#ECE7DC` | Dividers and grid lines |
| `--accent` | `#B44A2E` | Primary action, current time, important events |
| `--accent-deep` | `#943821` | Accent hover |
| `--accent-soft` | `#F4E4DC` | Accent selection |
| `--pine` | `#36594A` | Normal events and nature accent |
| `--pine-dark` | `#1C2A24` | Navigation rail |
| `--blue` | `#3E6476` | Containers and weather |
| `--gold` | `#9B6B22` | Casual events |
| `--plum` | `#6F4C62` | Goals and completed goals |

The navigation rail is `#1C2A24`. The selected navigation item uses `#F2EFE7` with `#1C211D` text, creating a clear inversion without a second accent color.

## Event palette

| Event type | Foreground | Background | Border or marker |
| --- | --- | --- | --- |
| Normal | `#2F4F43` | `#E9EFE9` | `#CBD9CE` |
| Important | `#FFFAF5` | `#B44A2E` | `#943821` |
| Casual | `#6F521B` | `#F7EDD9` | `#E5D2AE` |
| Container | `#3E6476` | `#E8F0F2` | `#B9CDD5` |
| Goal | `#6F4C62` | `#F0E6EC` | `#D8C4D1` |

Completed goals use the goal palette with a solid border and a compact completion marker at the completion time.

## Typography

| Role | Stack | Notes |
| --- | --- | --- |
| Display | `Iowan Old Style`, `Palatino Linotype`, `Book Antiqua`, `Songti SC`, `STSong`, `Noto Serif CJK SC`, Georgia, serif | Date headings, brand wordmark |
| Interface | `Avenir Next`, `Helvetica Neue`, `PingFang SC`, `Noto Sans SC`, system sans-serif | Navigation, body, controls, timeline |
| Mono | `SFMono-Regular`, `Cascadia Mono`, `Roboto Mono`, monospace | Eyebrows, legend, small metadata |

The display face is deliberately limited to the date and brand. The dense data surfaces stay in the interface face.

## Layout and motion

- Sidebar: 282 px expanded, 78 px collapsed.
- Calendar card radius: 16 px.
- Control radius: 8–10 px.
- Event radius: 9 px.
- Motion: 140–220 ms for controls; 1.15 s fade for the away-state blur.
- Focus: 2 px accent ring; no decorative outline.
- Away state: full-screen `backdrop-filter: blur(18px)` with a 1.15 s fade. Any pointer or keyboard event restores the workspace.

## MUI theme mapping

| MUI key | Value |
| --- | --- |
| `primary.main` | `#B44A2E` |
| `secondary.main` | `#36594A` |
| `background.default` | `#F2EFE7` |
| `background.paper` | `#FCFAF4` |
| `text.primary` | `#1C211D` |
| `text.secondary` | `#6D7168` |

MUI defaults are configured in `web/components/mui-provider.tsx`.

## CSS file map

| File | Responsibility |
| --- | --- |
| `web/app/styles/editorial.css` | Ink & Linen tokens, surfaces, typography, event colors, component overrides |
| `web/app/styles/minimal.css` | Structural fallback tokens and flat layout rules |
| `web/app/styles/shell.css` | Application shell, sidebar, top bar layout |
| `web/app/styles/views.css` | Day, week, and month calendar layouts |
| `web/app/styles/panels.css` | Event panel, dialogs, reminders, away overlay |

## Contrast notes

- Ink `#1C211D` on paper `#FCFAF4`: approximately 16.2:1.
- Muted `#6D7168` on paper `#FCFAF4`: approximately 4.8:1.
- White `#FFFAF5` on brick `#B44A2E`: approximately 5.0:1.
- Pine `#36594A` on soft green `#E9EFE9`: approximately 6.2:1.

These meet WCAG AA for normal text at the sizes used.
