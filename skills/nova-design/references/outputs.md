# Nova — Beyond the web

Part of the Nova design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for decks, documents, PDFs, emails, social posts, charts and print. Every value here comes from the same tokens as `tokens.json`.

## Using Nova beyond the web

Nova applies to every output. When asked for a deck, a document, a report, an email, a social post or a chart "for Nova" or "in Nova's style", build it from the tokens below — never from a default template or theme.

### Colour roles
| Role | Value | Use |
|---|---|---|
| Background | `#fafcfe` | Slide and page background |
| Surface | `#ffffff` | Cards, panels, table rows |
| Band | `#f5f5f5` | Section bands, divider slides, table headers |
| Ink | `#0a0908` | Headlines and body text |
| Ink 2 | `#4a4a68` | Secondary text |
| Muted | `#66666e` | Captions, footers, axis labels |
| Line | `#e6e6e9` | Rules, borders, chart gridlines |
| Accent | `#3c4eee` | One highlight per slide or page (primary actions, links and selected states) |
| On accent | `#ffffff` | Text on the accent |
| Secondary | `#7ee3ff` | Second brand colour: the second data series and secondary highlights, about one part to four of the primary |
| Success / warning / error | `#06824c / #a66100 / #cc3c1d` | Status only, never decoration |

### Type
- Headlines: **Poppins**, weight 500, tracking -.02em.
- Body: **Poppins**. Labels and code: **monospace**.
- If a face isn't installed, use the closest system font of the same style and say so — never silently swap to a default.

### Logo on every output
Every Nova output carries the logo — never just the name typed out. Use the SVG under **Brand assets** (or a PNG exported from it at 4×); keep the mark's own colour only where it reaches 3:1 against the background; otherwise use the one-colour version — `#ffffff` on ink or dark photos, `#ffffff` on the accent, `#0a0908` for monochrome. Never place the mark on a background of its own colour. Keep clear space equal to the mark's height and never stretch, outline or recolour it otherwise.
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
- **Theme** (set it on the master so every slide inherits it): dark 1 = `#0a0908`, light 1 = `#fafcfe`, dark 2 = `#4a4a68`, light 2 = `#f5f5f5`, accent 1–6 = `#3c4eee`, `#5597a9`, `#2b369e`, `#4a4a68`, `#66666e`, `#878ba5`; heading font = Poppins, body font = Poppins.
- **Title slide**: background `#fafcfe`; headline in Poppins 54–64 pt, ink; one-line subtitle in Poppins 20 pt, muted; the logo at the top left with clear space equal to its own height.
- **Section divider**: full-bleed `#f5f5f5` (or `#0a0908` with `#ffffff` text); section number in monospace.
- **Content slide**: title in Poppins 32–40 pt; body Poppins 18–24 pt, max six bullets; one accent highlight at most.
- **Shapes and cards**: fill `#ffffff`, 1 pt `#e6e6e9` border, corner radius 8px (about 0.08 in).
- **Charts**: series in the accent order above; gridlines `#e6e6e9`; labels `#66666e`; no 3-D, no gradients. Every series reaches 3:1 on the page; a chart with more than three series, or with two series close in colour, labels each series directly (core v2.1).
- **Footer**: monospace 10 pt in `#66666e`: Nova · title · page number.
- When generating .pptx with code (e.g. python-pptx), write these colours and fonts into the theme and master first, then add slides from the master.

### Documents and PDF reports (Word, Google Docs, PDF)
- Page `#fafcfe`, text `#0a0908`. H1 Poppins 28 pt, H2 20 pt, H3 15 pt; body Poppins 11 pt, line spacing 1.5.
- Table header row `#f5f5f5`, 1 pt `#e6e6e9` rules, numbers right-aligned in monospace.
- Callouts: `#ffffff` box with a 3 pt left rule in `#3c4eee`.
- Cover page: logo, title in Poppins, date and owner in monospace.

### Email, social and diagrams
- Email: 600 px column on `#fafcfe`; one primary button in `#3c4eee` with `#ffffff` text, 8px corners.
- Social: square 1080 × 1080 or 1200 × 628; headline in Poppins; accent used once; logo bottom-left.
- Diagrams: nodes `#ffffff` with `#e6e6e9` borders and 8px corners; connectors `#66666e`; the one emphasised node in `#3c4eee`.
