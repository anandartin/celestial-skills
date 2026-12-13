# USWDS-based — Beyond the web

Part of the USWDS-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using USWDS-based beyond the web

USWDS-based applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for USWDS-based" or "in USWDS-based's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#ffffff` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f0f0f0` | Section bands, divider slides, table headers |
| Ink | `#1b1b1b` | Headlines and body text |
| Ink 2 | `#1b1b1b` | Secondary text |
| Muted | `#565c65` | Captions, footers, axis labels |
| Line | `#dfe1e2` | Rules, borders, chart gridlines |
| Accent | `#005ea2` | One highlight per slide or page (primary actions, links and selected states) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#d83933` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#216e1f / #936f38 / #b50909` | Status only, never decoration |

### Type
- Headlines: **Merriweather**, weight 700, tracking -.02em.
- Body: **Source Sans 3**. Labels and code: **Roboto Mono**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every USWDS-based output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#1b1b1b` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#1b1b1b`, light 1 = `#ffffff`, dark 2 = `#1b1b1b`, light 2 = `#f0f0f0`, accent 1–6 = `#005ea2`, `#d83933`, `#094773`, `#1b1b1b`, `#565c65`, `#8695a0`; heading font = Merriweather, body font = Source Sans 3.
- **Title slide**: background `#ffffff`; headline in Merriweather 54–64 pt, ink; one-line subtitle in Source Sans 3 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f0f0f0` (or `#1b1b1b` with `#ffffff` text); section number in Roboto Mono.
- **Content slide**: title in Merriweather 32–40 pt; body Source Sans 3 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dfe1e2` border, corner radius 8px (about 0.08 in).
- **Charts**: series in the accent order above; gridlines `#dfe1e2`; labels `#565c65`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: Roboto Mono 10 pt in `#565c65`: USWDS-based · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#ffffff`, text `#1b1b1b`. H1 Merriweather 28 pt, H2 20 pt, H3 15 pt; body Source Sans 3 11 pt, line spacing 1.5.
- Table header row `#f0f0f0`, 1 pt `#dfe1e2` rules, numbers right-aligned in Roboto Mono.
- Callouts: `#ffffff` box with a 3 pt left rule in `#005ea2`.
- Cover page: logo, title in Merriweather, date and owner in Roboto Mono.

### Email, social and diagrams
- Email: 600 px column on `#ffffff`; one primary button in `#005ea2` with `#ffffff` text, 4px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Merriweather; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dfe1e2` borders and 8px corners; connectors `#565c65`; the one emphasised node in `#005ea2`.
