# Jupiter Admin Kit — Beyond the web

Part of the Jupiter Admin Kit design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Jupiter Admin Kit beyond the web

Jupiter Admin Kit applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Jupiter Admin Kit" or "in Jupiter Admin Kit's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#ffffff` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f3f6f8` | Section bands, divider slides, table headers |
| Ink | `#1c2830` | Headlines and body text |
| Ink 2 | `#34434d` | Secondary text |
| Muted | `#586873` | Captions, footers, axis labels |
| Line | `#dbe3e9` | Rules, borders, chart gridlines |
| Accent | `#507992` | One highlight per slide or page (primary blue-grey for actions and data (links in its deeper shade); secondary terracotta for the second series and highlights) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#a8562f` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#1e7a3e / #8a5a00 / #b42318` | Status only, never decoration |

### Type
- Headlines: **Public Sans**, weight 600, tracking -.02em.
- Body: **Public Sans**. Labels and code: **JetBrains Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Jupiter Admin Kit output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#1c2830` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#1c2830`, light 1 = `#ffffff`, dark 2 = `#34434d`, light 2 = `#f3f6f8`, accent 1–6 = `#507992`, `#a8562f`, `#3e5d70`, `#34434d`, `#586873`, `#8a959c`; heading font = Public Sans, body font = Public Sans.
- **Title slide**: background `#ffffff`; headline in Public Sans 54–64 pt, ink; one-line subtitle in Public Sans 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f3f6f8` (or `#1c2830` with `#ffffff` text); section number in JetBrains Mono.
- **Content slide**: title in Public Sans 32–40 pt; body Public Sans 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dbe3e9` border, corner radius 12px (about 0.13 in).
- **Charts**: series in the accent order above; gridlines `#dbe3e9`; labels `#586873`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: JetBrains Mono 10 pt in `#586873`: Jupiter Admin Kit · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#ffffff`, text `#1c2830`. H1 Public Sans 28 pt, H2 20 pt, H3 15 pt; body Public Sans 11 pt, line spacing 1.5.
- Table header row `#f3f6f8`, 1 pt `#dbe3e9` rules, numbers right-aligned in JetBrains Mono.
- Callouts: `#ffffff` box with a 3 pt left rule in `#507992`.
- Cover page: logo, title in Public Sans, date and owner in JetBrains Mono.

### Email, social and diagrams
- Email: 600 px column on `#ffffff`; one primary button in `#507992` with `#ffffff` text, 6px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Public Sans; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dbe3e9` borders and 12px corners; connectors `#586873`; the one emphasised node in `#507992`.
