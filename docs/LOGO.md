# SmartPlanner Brand Mark

## Name

The Brass Monogram

## Concept

The mark combines the two initials of SmartPlanner with a Victorian industrial vocabulary:

- **S** is built from a single serpentine gear belt. The teeth are generated along the offset curve rather than drawn as decoration, so the letter reads as a mechanical part.
- **P** is assembled from a vertical boiler pipe, a pressure-gauge bowl, a valve handwheel, pipe flanges, and copper rivets.
- A 24-tooth outer ring frames both letters and echoes the cycle of a calendar.
- The dark enamel field and the brass/copper finish keep the mark legible on the linen UI and on the dark navigation rail.

The mark is an original vector design. No stock logo, illustration, or template was used.

## Files

| File | Purpose |
| --- | --- |
| `web/public/brand/sp-logo.svg` | Full mark for the sidebar, boot screen, away overlay, and favicon |
| `web/public/brand/sp-mark.svg` | Compact mark asset |
| `web/app/icon.svg` | Browser icon |
| `mobile/assets/images/sp_mark.png` | Transparent mark for the Flutter app bar |
| `mobile/android/app/src/main/res/mipmap-*/ic_launcher.png` | Android launcher icons |
| `mobile/ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png` | iOS launcher icons |
| `docs/screenshots/logo.png` | 1024 px presentation export |

## Application

![Brand mark in the sidebar](screenshots/logo-web.png)

## Away state

The away overlay no longer uses the brand mark. It shows a large thinking emoji with the instruction `点击任意键继续`.

![Away state](screenshots/away-emoji.png)

## Mark palette

| Role | Value | Usage |
| --- | --- | --- |
| Enamel dark | `#16221C` | Outer medallion field |
| Enamel green | `#24362D` | Medallion depth |
| Brass highlight | `#E1C07B` | Gear and pipe highlights |
| Brass mid | `#B98A46` | Main metal body |
| Brass shadow | `#8A5E2C` | Metal depth |
| Copper | `#A9603D` | Flanges, rivets, valve hub |
| Copper deep | `#713D29` | Metal outline |
| Ivory dial | `#F7F0DF` | Pressure-gauge face |
| Indicator red | `#9C422A` | Gauge needle |

## Type relationships

The wordmark remains a serif face, while the mark is purely vector. The brass and copper palette is reserved for brand moments and does not replace the UI's semantic event colors.

## Usage

| Context | Size |
| --- | --- |
| Sidebar | 40 px |
| Boot screen | 92 px |
| Browser icon | 512 px source |
| Mobile app bar | 30 px |
| Android launcher | 48–192 px |
| iOS launcher | 20–1024 px |

## Reference points

The references below informed the industrial vocabulary and material palette only. No visual asset was copied.

| Reference | What it informed |
| --- | --- |
| https://en.wikipedia.org/wiki/Steampunk | Brass, copper, gauge, gear, and Victorian mechanical vocabulary |
| https://www.vam.ac.uk/ | Industrial material references and restrained ornament |
| https://www.steampunkworkshop.com/ | Functional mechanical assemblies rather than decorative clutter |
| https://m3.material.io/ | Legibility at small icon sizes and contrast discipline |

## Accessibility notes

- The mark is decorative when paired with the SmartPlanner wordmark; the image alt is empty in the sidebar and boot contexts.
- In the away overlay the mark uses the SmartPlanner name as alt text.
- The mark does not encode state by color alone; the away overlay also shows a text instruction.
