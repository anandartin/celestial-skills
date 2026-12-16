# Kiln Studio — Beyond the web

Part of the Kiln Studio design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Kiln Studio beyond the web

Kiln Studio applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Kiln Studio" or "in Kiln Studio's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#f6f5f1` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#ecebe7` | Section bands, divider slides, table headers |
| Ink | `#111111` | Headlines and body text |
| Ink 2 | `#515150` | Secondary text |
| Muted | `#6b6862` | Captions, footers, axis labels |
| Line | `#dcd9d1` | Rules, borders, chart gridlines |
| Accent | `#ff4f1f` | One highlight per slide or page (links, focus and the primary action) |
| On accent | `#111111` | Text on the accent |
| Secondary | `#1f3d2b` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#2e6b3a / #8a5a00 / #a8152e` | Status only, never decoration |

### Type
- Headlines: **Space Grotesk**, weight 600, tracking -.03em.
- Body: **Inter**. Labels and code: **IBM Plex Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Kiln Studio output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#111111` on the accent, `#111111` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#111111`, light 1 = `#f6f5f1`, dark 2 = `#515150`, light 2 = `#ecebe7`, accent 1–6 = `#ff4f1f`, `#1f3d2b`, `#ac391a`, `#515150`, `#6b6862`, `#9c8178`; heading font = Space Grotesk, body font = Inter.
- **Title slide**: background `#f6f5f1`; headline in Space Grotesk 54–64 pt, ink; one-line subtitle in Inter 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#ecebe7` (or `#111111` with `#ffffff` text); section number in IBM Plex Mono.
- **Content slide**: title in Space Grotesk 32–40 pt; body Inter 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dcd9d1` border, corner radius 2px (about 0.02 in).
- **Charts**: series in the accent order above; gridlines `#dcd9d1`; labels `#6b6862`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: IBM Plex Mono 10 pt in `#6b6862`: Kiln Studio · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#f6f5f1`, text `#111111`. H1 Space Grotesk 28 pt, H2 20 pt, H3 15 pt; body Inter 11 pt, line spacing 1.5.
- Table header row `#ecebe7`, 1 pt `#dcd9d1` rules, numbers right-aligned in IBM Plex Mono.
- Callouts: `#ffffff` box with a 3 pt left rule in `#ff4f1f`.
- Cover page: logo, title in Space Grotesk, date and owner in IBM Plex Mono.

### Email, social and diagrams
- Email: 600 px column on `#f6f5f1`; one primary button in `#ff4f1f` with `#111111` text, 2px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Space Grotesk; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dcd9d1` borders and 2px corners; connectors `#6b6862`; the one emphasised node in `#ff4f1f`.
