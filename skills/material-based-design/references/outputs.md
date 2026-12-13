# Material-based — Beyond the web

Part of the Material-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Material-based beyond the web

Material-based applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Material-based" or "in Material-based's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#fef7ff` | Slide and page background |
| Surface | `#f7f2fa` | Cards, panels, table rows |
| Band | `#f3edf7` | Section bands, divider slides, table headers |
| Ink | `#1d1b20` | Headlines and body text |
| Ink 2 | `#5c595e` | Secondary text |
| Muted | `#49454f` | Captions, footers, axis labels |
| Line | `#cac4d0` | Rules, borders, chart gridlines |
| Accent | `#6750a4` | One highlight per slide or page (primary actions, selection, links and the active indicator) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#625b71` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#1f8a4c / #b86e00 / #b3261e` | Status only, never decoration |

### Type
- Headlines: **Roboto**, weight 400, tracking -.01em.
- Body: **Roboto**. Labels and code: **Roboto Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Material-based output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#1d1b20` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
| Output | Where the logo goes |
|---|---|
| Web and app UI | Top-left of the header on every page and screen; again in the footer; the mark as favicon and app icon |
| Presentations | Title slide, top-left (about 0.5 in tall); every slide's footer, bottom-left (about 0.25 in); the closing slide |
| Print, articles, whitepapers | Cover or masthead, top-left; running header on every page; back cover or colophon |
| Banners and ads | Every size, top-left or left of the message, at least 24 px tall digital / 40 mm on a roll-up |
| Posters and social posts | Top-left, plus the sign-off at the bottom |
| Email | Header (120–160 px wide) and footer |
| Native apps | Navigation bar on the first screen (iOS: an asset named BrandLogo; Android: res/drawable/brand_logo) |

### Presentations (PowerPoint, Keynote, Google Slides)
- 16:9, 13.333 × 7.5 in (1920 × 1080). Margins 0.6 in; a 12-column grid.
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#1d1b20`, light 1 = `#fef7ff`, dark 2 = `#5c595e`, light 2 = `#f3edf7`, accent 1–6 = `#6750a4`, `#4d3d76`, `#8f81aa`, `#5c595e`, `#49454f`, `#8d8698`; heading font = Roboto, body font = Roboto.
- **Title slide**: background `#fef7ff`; headline in Roboto 54–64 pt, ink; one-line subtitle in Roboto 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f3edf7` (or `#1d1b20` with `#ffffff` text); section number in Roboto Mono.
- **Content slide**: title in Roboto 32–40 pt; body Roboto 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#f7f2fa`, 1 pt `#cac4d0` border, corner radius 12px (about 0.13 in); buttons and tags are pills.
- **Charts**: series in the accent order above; gridlines `#cac4d0`; labels `#49454f`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: Roboto Mono 10 pt in `#49454f`: Material-based · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#fef7ff`, text `#1d1b20`. H1 Roboto 28 pt, H2 20 pt, H3 15 pt; body Roboto 11 pt, line spacing 1.5.
- Table header row `#f3edf7`, 1 pt `#cac4d0` rules, numbers right-aligned in Roboto Mono.
- Callouts: `#f7f2fa` box with a 3 pt left rule in `#6750a4`.
- Cover page: logo, title in Roboto, date and owner in Roboto Mono.

### Email, social and diagrams
- Email: 600 px column on `#fef7ff`; one primary button in `#6750a4` with `#ffffff` text, pill-shaped.
- Social: square 1080 × 1080 or 1200 × 628; headline in Roboto; accent used once; logo bottom-left.
- Diagrams: nodes `#f7f2fa` with `#cac4d0` borders and 12px corners; connectors `#49454f`; the one emphasised node in `#6750a4`.
