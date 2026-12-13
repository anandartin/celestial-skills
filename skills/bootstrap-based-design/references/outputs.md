# Bootstrap-based — Beyond the web

Part of the Bootstrap-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Bootstrap-based beyond the web

Bootstrap-based applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Bootstrap-based" or "in Bootstrap-based's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#ffffff` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f8f9fa` | Section bands, divider slides, table headers |
| Ink | `#212529` | Headlines and body text |
| Ink 2 | `#212529` | Secondary text |
| Muted | `#595c5f` | Captions, footers, axis labels |
| Line | `#dee2e6` | Rules, borders, chart gridlines |
| Accent | `#0d6efd` | One highlight per slide or page (primary actions, links, active and selected states) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#6c757d` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#198754 / #664d03 / #dc3545` | Status only, never decoration |

### Type
- Headlines: **system-ui**, weight 500, tracking -.01em.
- Body: **system-ui**. Labels and code: **ui-monospace**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Bootstrap-based output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#212529` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#212529`, light 1 = `#ffffff`, dark 2 = `#212529`, light 2 = `#f8f9fa`, accent 1–6 = `#0d6efd`, `#1454b3`, `#6893d3`, `#212529`, `#595c5f`, `#8292a9`; heading font = system-ui, body font = system-ui.
- **Title slide**: background `#ffffff`; headline in system-ui 54–64 pt, ink; one-line subtitle in system-ui 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f8f9fa` (or `#212529` with `#ffffff` text); section number in ui-monospace.
- **Content slide**: title in system-ui 32–40 pt; body system-ui 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#dee2e6` border, corner radius 6px (about 0.06 in).
- **Charts**: series in the accent order above; gridlines `#dee2e6`; labels `#595c5f`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: ui-monospace 10 pt in `#595c5f`: Bootstrap-based · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#ffffff`, text `#212529`. H1 system-ui 28 pt, H2 20 pt, H3 15 pt; body system-ui 11 pt, line spacing 1.5.
- Table header row `#f8f9fa`, 1 pt `#dee2e6` rules, numbers right-aligned in ui-monospace.
- Callouts: `#ffffff` box with a 3 pt left rule in `#0d6efd`.
- Cover page: logo, title in system-ui, date and owner in ui-monospace.

### Email, social and diagrams
- Email: 600 px column on `#ffffff`; one primary button in `#0d6efd` with `#ffffff` text, 6px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in system-ui; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#dee2e6` borders and 6px corners; connectors `#595c5f`; the one emphasised node in `#0d6efd`.
