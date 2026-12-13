# Kiln Studio — Templates

Part of the Kiln Studio design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for a whole page, app screen, journey or starter project: the composition to follow and the starter files. Every value here comes from the same tokens as `tokens.json`.

## Templates (core v2.2)

Ready-made compositions of the components and patterns (`references/components.md`, `references/patterns.md`), drawn in Kiln Studio's tokens. Build any page, screen, journey or document from the recipe that fits; swap the copy and data, keep the order, and take every value from the tokens. Every screen also needs its empty, loading and error states from *Patterns*. The starter code and documents sit beside this file in `templates/` (in the download and the public repository), and a linked copy lists each one's web address under *Files with this skill*.

### Marketing pages
Kiln Studio's default landing layout is **Feature landing**; the other two suit other briefs. Sections run top to bottom in this order.

**Kiln Studio's hero** — centred: the eyebrow, a display headline, one sentence and the two buttons; on the section band (`#ecebe7`). The starter web and mobile templates draw exactly this.

**Feature landing (default)**
1. Top bar on the band surface (logo, four links, sign-in and the primary button)
2. Hero: an announcement badge, one headline, a lead paragraph, the primary and a secondary button, a trust line
3. Features: an eyebrow, an H2 and four numbered cards in a row
4. How it works: three steps beside a product picture in a card
5. A full-width customer quote with name and role
6. A band of four big numbers with labels
7. A row of customer names
8. Spotlight: tabs over three cards that show the product (people, money, messages)
9. What is included: a checklist grid and a money-back badge
10. One pricing card: plan name, price, what it includes and the button
11. FAQ: topic chips over an accordion with the first answer open
12. A closing card: "Still have questions?" and a contact button
13. Footer: logo and tagline, then link columns

**Editorial**
1. A slim top bar (logo, links, sign-in, ink button)
2. Hero: a large display headline and lede on the left, one big result figure with a mono label on the right
3. A hairline rule, an H2 and four numbered steps (01 / CONNECT …)
4. A band with three big numbers (the middle one may take the secondary brand colour) and a pull quote
5. Numbered argument sections: a mono label, an H3, body copy, a list of uses, and a media panel
6. A trust section: certificates and a row of customer names
7. A centred closing headline with the primary and secondary buttons
8. A footer of five link columns under the logo

**Product-led**
1. A minimal top bar (the logo and wordmark as the brand writes its name, one ink button, a menu button on phones)
2. Hero: a headline and lead, centred, with two buttons
3. A large product frame on a photo: the app shell with its side navigation and working screen (the dashboard of the first app area where the brand has them)
4. A row of customer names
5. A prompt card: a question and an example request in a pill input
6. A four-up grid: an illustration icon, a title and a line each
7. Alternating sections: a headline, a paragraph and a link beside a product frame
8. A closing call to action with two buttons
9. A footer of seven link columns under the logo

### Application screens
**Shell.** A fixed top bar (menu button on small screens, logo, search, notifications, avatar); a side navigation with icons, grouped destinations, counts and the current page marked; a scrolling main area at the `wrap` width with a page header (greeting or title, a short line, a date-range button). Below 1024px the side navigation becomes a drawer behind the menu button.

**Dashboard (the default screen).** A main card with four KPIs and an area chart (this year against last); three cards in a row (a big number with a split bar, leads by day, today's tasks with checkboxes); two cards (a line chart, a donut with legend); two more (a stacked bar, a report card with sparklines and Export); then a data table with search, actions, filters, row selection, status dots, ratings and pagination. Charts use the primary, then the secondary or declared data colours.

**Screen kinds.** Each app area is built from these:
- **Dashboard**: page title and date range; a row of KPI tiles (label, value, change badge); a main chart card; two or three supporting cards (chart, list, tasks); a data table.
- **List**: title with count and the primary action; search, filter chips and a filter button; a table with checkbox column, status badges, row actions and pagination; empty, loading and no-results states.
- **Detail**: breadcrumb; title with status badge and actions; summary fields in a structured list; tabs (details, activity, files); an activity timeline; a side card with key facts.
- **Form**: title and helper text; labelled fields in groups with helper and error text; one primary and one secondary button at the foot; inline validation and a success toast.
- **Kanban**: columns by status with counts; cards with title, owner avatar and tags; an add button per column; drag handles with a keyboard alternative.
- **Calendar**: month or week grid with today marked; events as coloured chips (colour is never the only cue); a side list of upcoming items; previous, next and today controls.
- **Inbox**: a three-pane layout: folders, a message list with unread dots and badges, and the open thread with a reply box.
- **Todo**: tasks with checkboxes, tags, due dates and priority; filter tabs (all, today, upcoming, done); an add-task field.
- **Auth**: a centred card on the band surface: logo, title, fields, the primary button, a secondary link; errors written in words beside the field.
- **Error**: a centred status code, a plain-language headline and explanation, and buttons to go back or home.

### Journeys
Whole flows composed from the components in order. Each step names the screen and the core parts it uses.

**User journey**
1. **Discover**: Landing page with one headline and one primary action (marketing hero)
2. **Sign up**: Auth card: email, password, one social option (auth card)
3. **Onboard**: Welcome choice → 4-step checklist (onboarding)
4. **First task**: The core screen with a guided empty state (dashboard · empty state)
5. **Success**: Toast + next-step suggestion (feedback)

**Customer journey**
1. **Browse**: Product grid with filters (list + filters)
2. **Product**: Detail with gallery, price and add to cart (detail)
3. **Cart**: Line items, totals, promo field (table + totals)
4. **Checkout**: Address and payment in one column (form)
5. **Confirmed**: Order number, status badge, what happens next (confirmation)

**Workflow journey**
1. **Inbox**: New item arrives with a needs-attention badge (inbox)
2. **Triage**: Assign, label, set priority (form + chips)
3. **Approve**: AI-drafted action with an approval step (AI approval)
4. **Run**: Progress with live status (progress)
5. **Report**: Outcome logged, exportable (table + export)

### Screens: starter code
The same tokens as code for each platform.

- **Web**: A starter you can drop into any web project: `tokens.css` carries every colour, font, radius and shadow as CSS variables plus base components; `index.html` is a minimal page wired to it; `tailwind.config.js` maps the same tokens for Tailwind. Files: `templates/screens/web/tokens.css`, `templates/screens/web/index.html`, `templates/screens/web/tailwind.config.js`.

- **Mobile web**: Mobile-first responsive web: the same `tokens.css`, plus a one-column page with a sticky header, full-width primary action, safe-area padding and a bottom tab bar that grows to two columns at 720px. Files: `templates/screens/mobile/tokens.css`, `templates/screens/mobile/mobile.html`.

- **iOS**: SwiftUI: `Theme.swift` exposes the palette and semantic roles as `Color` extensions, the type roles as `Font` helpers, the radii, and a `PrimaryButtonStyle`; `ContentView.swift` shows a NavigationStack + List + TabView screen using them. Add the font files to the target and Info.plist. Files: `templates/screens/ios/KilnStudioTheme.swift`, `templates/screens/ios/ContentView.swift`.

- **Android**: Jetpack Compose / Material 3: `Color.kt` holds the palette, `Theme.kt` maps it to a `lightColorScheme`, typography and shapes, and `HomeScreen.kt` is a Scaffold with a top app bar, extended FAB and navigation bar. Register the fonts under `res/font`. Files: `templates/screens/android/Color.kt`, `templates/screens/android/Theme.kt`, `templates/screens/android/HomeScreen.kt`.

**Structure of the web starter** (`template:screen-web`)

Regions, top to bottom:
- **Header** (`banner`), the pattern `pattern:core-global-header`: Logo ← `core:logo`; Destinations (one or more) ← `core:link`; Main action ← `core:button`; Menu button on small screens ← `core:icon-button`
- **Hero** (`main`), the pattern `pattern:core-hero`: Eyebrow (optional) ← `core:heading`; Headline ← `core:heading`; Lead ← `core:text`; Actions (one or more) ← `core:button`; Result figure or brand mark (optional) ← `core:stat-card`, `core:logo`
- **Brand photo** (`region`), optional: Photo with its credit ← `core:image`
- **Features** (`region`), the pattern `pattern:core-feature-grid`: Feature cards (one or more) ← `core:card`

Constraints:
- One main action in the header and the hero; the second hero action is secondary.
- Every value comes from tokens.css; no fixed colours.

Responsive:
- Mobile: Destinations fold behind the menu button; the hero stacks with its figure after the text; cards run in one column.
- Desktop: The hero sits centred or split with its figure; cards run three across at the wrap width.

Accessibility:
- Must have one h1, in the hero.
- The menu button must have an accessible name and report aria-expanded.
- The photo must keep its alt text and its credit.

States: Empty — not described; Loading — not described; Error — not described; Partial data — not described; Long content — The headline wraps at about 16 characters per line; cards in a row grow to the tallest.

**Structure of the mobile starter** (`template:screen-mobile`)

Regions, top to bottom:
- **Header** (`banner`), the pattern `pattern:core-global-header`: Logo ← `core:logo`; Main action ← `core:button`; Menu button ← `core:icon-button`
- **Content** (`main`): Hero: eyebrow, headline, lead, action ← `pattern:core-hero`; Cards (one or more) ← `core:card`
- **Tab bar** (`navigation`), the pattern `pattern:core-navigation`: Four or five destinations (one or more)

Constraints:
- Controls are at least 44px tall to touch.
- The tab bar marks the current destination with aria-current.

Responsive:
- Mobile: Built for 390–430px; content scrolls between the fixed header and tab bar.

Accessibility:
- Must have one h1.
- The current tab must carry aria-current="page".

States: Empty — not described; Loading — not described; Error — not described; Partial data — not described; Long content — Text wraps; the header and tab bar stay fixed while the content scrolls.

### Documents
Print and digital documents as token-driven HTML. The site's Templates tab also builds each one as a real .docx or .pptx.

- **Article** (Web, Print · A4): Long-form article: eyebrow, balanced headline, dek, byline, drop cap, pull-quote, stat callout and a data table at a 65ch measure. The print variant is A4 with two columns and `@page` margins; the .docx keeps the same hierarchy in Word styles. Files: `templates/documents/article-digital.html`, `templates/documents/article-print.html`.

- **Whitepaper** (Print · A4, Print · US Letter): Whitepaper: accent-banded cover with a hero stat, contents with dot leaders, running heads and folios, two-column body, key-finding callouts and a results table. A4 or US Letter; the .docx carries headers, footers and page numbers. Files: `templates/documents/whitepaper-a4.html`, `templates/documents/whitepaper-letter.html`.

- **Presentation** (16:9): 16:9 deck, seven slide types: title, section divider, statement with one accent phrase, bullets on hairlines, before/after two-column, data table, and an accent closing slide. The .pptx is built with the same tokens and fonts. Files: `templates/documents/presentation-16x9.html`.

- **Poster** (Print · A3, Social · 1080×1350): One big typographic statement in the display face with the last word in the accent, an accent edge band, and the brand lockup at the foot. A3 portrait for print, 1080×1350 for social; the .pptx is a single custom-size slide you can export to PDF or PNG. Files: `templates/documents/poster-a3.html`, `templates/documents/poster-1080x1350.html`.

- **Banner** (Digital ad sizes, Print · roll-up 850×2000): Digital ad set (728×90 leaderboard, 300×250 rectangle, 1080×1080 square, 1200×628 landscape) or an 850×2000 mm roll-up, each with logo, headline and button from the tokens. The .pptx has one custom-size slide per format. Files: `templates/documents/banners-digital.html`, `templates/documents/banners-print.html`.

### Custom templates
Templates added for Kiln Studio beside the standard set. Each is drawn from the skill's tokens (`var(--mk-*)`) and ships as a starter file.

**Case Study** (Marketing page) — `templates/custom/case-study.html`
A single project page for the studio website: the case-study hero with credits, a full-bleed image, challenge / approach / outcome, three result figures, a client quote, process steps, a next-project link and the contact band. Use it for every published project.
Built from: core:button, core:link, core:heading, core:text, core:stat-card, core:logo, component:project-figure, component:quote-band, component:next-project-link, pattern:core-global-header, pattern:case-study-hero-with-credits, pattern:core-article-body, pattern:core-stats-row, pattern:numbered-process-steps, pattern:contact-band.

Regions, top to bottom:
- **Global header** (`banner`), the pattern `pattern:core-global-header`: Logo ← `core:logo` (Logo); Primary navigation (one or more) ← `core:link` (Link); Contact action ← `core:button` (Button)
- **Case-study hero with credits** (`main`), the pattern `pattern:case-study-hero-with-credits` (Case-study hero with credits): Mono eyebrow (CASE / CLIENT) ← `core:heading` (Heading); Display headline ← `core:heading` (Heading); One-sentence summary ← `core:text` (Text); Credits (Client, Year, Scope, Team) (one or more) ← `core:text` (Text)
- **Full-bleed project image** (`region`), the pattern `pattern:case-study-hero-with-credits` (Case-study hero with credits): Project image with caption ← `component:project-figure` (Project figure)
- **Challenge / approach / outcome** (`region`), the pattern `pattern:core-article-body`: Narrative blocks (one or more) ← `core:heading` (Heading), `core:text` (Text)
- **Result figures** (`region`), the pattern `pattern:core-stats-row`: Three figures (one or more) (optional) ← `core:stat-card` (Stat card)
- **Client quote** (`region`), the pattern `pattern:core-article-body`: Pull quote (optional) ← `component:quote-band` (Quote band)
- **Numbered process steps** (`region`), the pattern `pattern:numbered-process-steps` (Numbered process steps): Section title ← `core:heading` (Heading); Steps (one or more) ← `core:heading` (Heading), `core:text` (Text)
- **Next project** (`navigation`), the pattern `pattern:core-navigation`: Next-project link ← `component:next-project-link` (Next-project link)
- **Contact band** (`contentinfo`), the pattern `pattern:contact-band` (Contact band): Display line ← `core:heading` (Heading); Email link ← `core:link` (Link); Primary action ← `core:button` (Button); Logo ← `core:logo` (Logo)

Constraints:
- Exactly one signal orange-red primary button per page, in the contact band; the header contact action is the outlined secondary button.
- The headline is Space Grotesk 600 with -0.03em tracking, in sentence case, and spans at most 10 of the 12 columns.
- Credits, eyebrows and step numbers are IBM Plex Mono, uppercase, tracked +0.06em and set in the muted warm grey.
- Structure comes only from 1px hairlines (--mk-line). There are no shadows, no gradients and no corners beyond 2px.
- Project imagery runs edge to edge, is never tinted with the accent and never has text set over it.
- The contact band should sit on the deep green #1f3d2b, but no token exposes it yet. Proposed extension: --mk-brand2 (deep green #1f3d2b, job: brand panels and the second data series; never a status colour). Until it exists, the band renders
- Result figures are facts the client can verify. At most three, with no adjectives.

Responsive:
- Mobile: Narrative, results and process columns stack to full width. Vertical hairlines become top hairlines, and the headline steps down to 48px.
- Tablet: Narrative and results stay in rows that wrap. Process steps fall into two columns of two, and the credits wrap two per row.
- Desktop: Content sits on the 12-column grid with 5% margins, and the headline spans 10 columns. Narrative uses three columns, results three cells and process four columns, all divided by hairlines.

Accessibility:
- Must use a single h1 for the project headline and h2/h3 in order below it.
- Must give the project image a text alternative that describes the work shown.
- Must mark the current section in the header nav with aria-current.
- Must keep the email link and buttons with a visible --mk-focus ring.
- Must keep muted mono text at 12px or larger and at AA contrast on paper.

States: Empty — With no verified figures, the results row is omitted rather than filled with placeholders; Loading — The project figure holds its 16:7 frame on --mk-band with a mono LOADING IMAGE label, so the layout does not shift; Error — If the image fails, the band frame stays and shows its alt text as a mono caption; Partial data — The quote band and results are optional. The page closes the gap with a single hairline; Long content — The headline wraps within 10 columns, and credits wrap onto further rows above the same hairline.

Examples:
- **Nordhavn Ferries** (Default) — A full case study with every region filled: eyebrow: “CASE / NORDHAVN FERRIES”; headline: “A ferry line that reads like a timetable.”; summary: “Identity, booking site and on-board wayfinding for a coastal operator running 14 routes.”; credits: “Client Nordhavn Ferries · Year 2024 · Scope Identity, Web, Wayfinding · Team 6”
- **Atlas Archive** (Partial data) — There is no client quote yet, so the quote region is omitted: eyebrow: “CASE / ATLAS ARCHIVE”; headline: “An archive you can search by feeling.”; summary: “A research tool for 2.1 million photographs, built with the archive's own curators.”
- **Municipal Library Network** (Long content) — A long headline and seven credits wrap within the grid: headline: “One library card, forty-two branches and a system that finally speaks the same language.”; credits: “Client · Year · Scope · Strategy · Design · Engineering · Team 11”
