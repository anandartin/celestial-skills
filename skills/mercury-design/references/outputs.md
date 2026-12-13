# Mercury — Beyond the web

Part of the Mercury design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Mercury beyond the web

Mercury applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Mercury" or "in Mercury's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#fbfbfc` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f1f2f5` | Section bands, divider slides, table headers |
| Ink | `#14161b` | Headlines and body text |
| Ink 2 | `#33373f` | Secondary text |
| Muted | `#5c6270` | Captions, footers, axis labels |
| Line | `#dcdfe6` | Rules, borders, chart gridlines |
| Accent | `#2547d0` | One highlight per slide or page (actions, links and agent states) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#0e7a83` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#1d7a4c / #8a5a00 / #b42318` | Status only, never decoration |

### Type
- Headlines: **Manrope**, weight 700, tracking -.02em.
- Body: **Manrope**. Labels and code: **DM Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Mercury output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#14161b` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#14161b`, light 1 = `#fbfbfc`, dark 2 = `#33373f`, light 2 = `#f1f2f5`, accent 1–6 = `#2547d0`, `#0e7a83`, `#1f3691`, `#33373f`, `#5c6270`, `#888ea6`; heading font = Manrope, body font = Manrope.
- **Title slide**: background `#fbfbfc`; headline in Manrope 54–64 pt, ink; one-line subtitle in Manrope 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f1f2f5` (or `#14161b` with `#ffffff` text); section number in DM Mono.
- **Content slide**: title in Manrope 32–40 pt; body Manrope 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dcdfe6` border, corner radius 16px (about 0.17 in).
- **Charts**: series in the accent order above; gridlines `#dcdfe6`; labels `#5c6270`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: DM Mono 10 pt in `#5c6270`: Mercury · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#fbfbfc`, text `#14161b`. H1 Manrope 28 pt, H2 20 pt, H3 15 pt; body Manrope 11 pt, line spacing 1.5.
- Table header row `#f1f2f5`, 1 pt `#dcdfe6` rules, numbers right-aligned in DM Mono.
- Callouts: `#ffffff` box with a 3 pt left rule in `#2547d0`.
- Cover page: logo, title in Manrope, date and owner in DM Mono.

### Email, social and diagrams
- Email: 600 px column on `#fbfbfc`; one primary button in `#2547d0` with `#ffffff` text, 8px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Manrope; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dcdfe6` borders and 16px corners; connectors `#5c6270`; the one emphasised node in `#2547d0`.
