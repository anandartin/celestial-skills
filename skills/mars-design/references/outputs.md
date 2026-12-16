# Mars — Beyond the web

Part of the Mars design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Mars beyond the web

Mars applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Mars" or "in Mars's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#fbf7f6` | Slide and page background |
| Surface | `#f6efee` | Cards, panels, table rows |
| Band | `#f0e7e7` | Section bands, divider slides, table headers |
| Ink | `#241721` | Headlines and body text |
| Ink 2 | `#451804` | Secondary text |
| Muted | `#735650` | Captions, footers, axis labels |
| Line | `#dccac7` | Rules, borders, chart gridlines |
| Accent | `#c1440e` | One highlight per slide or page (primary rust for the action and stat numbers; secondary wine for the second series and highlights) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#741630` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#3a733b / #8a4f00 / #a81b28` | Status only, never decoration |

### Type
- Headlines: **IBM Plex Serif**, weight 300, tracking -.035em.
- Body: **Inter**. Labels and code: **Geist Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Mars output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#241721` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#241721`, light 1 = `#fbf7f6`, dark 2 = `#451804`, light 2 = `#f0e7e7`, accent 1–6 = `#c1440e`, `#741630`, `#8a3415`, `#451804`, `#735650`, `#9d827e`; heading font = IBM Plex Serif, body font = Inter.
- **Title slide**: background `#fbf7f6`; headline in IBM Plex Serif 54–64 pt, ink; one-line subtitle in Inter 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f0e7e7` (or `#241721` with `#ffffff` text); section number in Geist Mono.
- **Content slide**: title in IBM Plex Serif 32–40 pt; body Inter 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#f6efee`, 1 pt `#dccac7` border, corner radius 12px (about 0.13 in).
- **Charts**: series in the accent order above; gridlines `#dccac7`; labels `#735650`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: Geist Mono 10 pt in `#735650`: Mars · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#fbf7f6`, text `#241721`. H1 IBM Plex Serif 28 pt, H2 20 pt, H3 15 pt; body Inter 11 pt, line spacing 1.5.
- Table header row `#f0e7e7`, 1 pt `#dccac7` rules, numbers right-aligned in Geist Mono.
- Callouts: `#f6efee` box with a 3 pt left rule in `#c1440e`.
- Cover page: logo, title in IBM Plex Serif, date and owner in Geist Mono.

### Email, social and diagrams
- Email: 600 px column on `#fbf7f6`; one primary button in `#c1440e` with `#ffffff` text, 4px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in IBM Plex Serif; accent used once; logo bottom-left.
- Diagrams: nodes `#f6efee` with `#dccac7` borders and 12px corners; connectors `#735650`; the one emphasised node in `#c1440e`.
