# Nova — Patterns

Part of the Nova design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications and sign-in. Every value here comes from the same tokens as `tokens.json`.

## Patterns (core v2.0)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in Nova and in any other brand. Nova's own signature patterns follow at the end.

### Navigation
- **App shell:** side navigation with the logo on top and 4–7 destinations (icon and label), one marked current (`aria-current="page"`); content on the right under a page title.
- **Breadcrumb and tabs** show the same current location as the navigation; they never disagree.
- **Mobile:** a top bar (menu · title · one action); destinations move into a drawer or a bottom bar of up to 5 items.

### Forms
- One column, labels above fields, helper text below, one primary action at the end with the secondary beside it.
- Validate on blur and on submit, never while typing. The error sits under the field in text with an icon, the border turns to the error colour, and the typed value is kept.
- **Multi-step:** a step indicator (done · current · upcoming), one task per step, Back never loses answers, and the last step reviews everything before submit.

### Search
- **Command palette** (⌘K / Ctrl+K): one input, results grouped by type with the match highlighted; ↑ ↓ to move, Enter to open, Esc to close.
- **Results list:** a search field with removable filter chips, a result count, and an empty result that says what to change.

### Tables
- Dense and scannable: the first cell is the record, numbers right-aligned, status as a badge with text, row actions in a trailing menu.
- Sortable headers announce their sort order; search and filters sit above; bulk actions appear only after a selection.

### Global header
- Product switcher, current area, search (⌘K), help, notifications and account — in the same order on every page.

### Common actions
- Primary action on the right; the rest in an overflow menu in the order edit, duplicate, export, then destructive last and separated, with "…" when it asks to confirm.
- Bulk actions replace the toolbar only while something is selected and always say how many ("3 selected").

### Sign-in
- Passkey first, then email and password with Show; paste and password managers work; no memory or puzzle tests.
- An error never says which of email or password was wrong; the email stays filled in; after repeated failures offer a sign-in link.

### Filtering
- A filter panel with counts next to each option and a button that says how many results it will show.
- Applied filters are removable chips with Clear all, and the result count is written out ("Showing 170 of 212").

### Dialogs
- Only when the person must decide or must know now: one purpose, a title that says it, Escape closes and focus returns.
- Form dialogs for short input on one object; passive dialogs for information with one next step; confirmations only for what can't be undone.

### Disclosures
- "Show more" names what it reveals and becomes "Show less" in place; expandable rows open under their row with a chevron and aria-expanded.

### Empty states
- First use teaches by doing; **no results** repeats the search, suggests a fix and offers to clear filters; **couldn't load** says what failed and offers Try again; **no access** names who can grant it.

### Loading
- Skeletons keep the final layout so nothing jumps; long work shows real progress and an estimate and lets the person keep working.

### Notifications
- One notification centre: unread items are bold with a dot and the count is written out; Mark all as read; each item opens where it happened.

### Disabled and read-only
- Disabled controls always show the reason next to them; read-only values are selectable text with one clear Edit.

### Text toolbar
- Grouped formatting buttons with names; pressed styles look and announce pressed (aria-pressed); arrow keys move along the toolbar.

### Onboarding
- **Welcome:** a greeting by name and one decision (template, import or blank).
- **Checklist:** 3–5 tasks with a progress count ("2 of 4"); each task opens where it is done.
- **First-run empty state:** an icon, one sentence on what goes here, one primary action — teach by doing.

### Feedback
- **Toast** for something that happened (dismisses itself, with Undo where possible); **alert** for something that needs attention (stays until resolved).
- **Confirmation** only for what can't be undone: name the thing and the consequence ("Delete “Atlas”? This removes 42 issues"), and the destructive button names the action.
- Status always pairs colour with an icon and words.

### AI interactions
- A prompt that invites a job, a streamed answer that cites its sources, and 2–3 suggestions to continue.
- Anything irreversible stops at an **approval step** — what will happen, why, and the data it touches — with Approve, Edit and Reject. Never act first.
- Long runs show progress; the person's prompt stays editable.

### Nova signature patterns
- **Black hero with star** — Open marketing pages and decks Anatomy: #0A0908 panel → white wordmark → thin grey rules radiating from the star → Heading 1 in white. Tokens: ink, on-ink, line-strong.
- **Automation card** — Present an automation or capability Anatomy: 24px line icon → Heading 6 → two-line Body Small → outline button → icon button → link with arrow. Tokens: surface-card, ink, accent, line. Built from: core:card, core:button, core:icon-button, core:link.
- **Labelled form field** — Collect input clearly Anatomy: Body Medium Bold label → 48px field with inner shadow → helper text. Tokens: surface-card, ink, line-strong, danger, success. Built from: core:input.
- **Chip categories** — Tag automations by type Anatomy: 6px tags in pastel chip fills with black text. Tokens: chip palette, ink. Built from: core:tags.
- **Step-by-step setup** — Walk someone through setting up an automation one decision at a time Anatomy: Breadcrumb and title with a draft badge → horizontal Stepper → the current step in a card (step count, question, fields with inline errors) beside a "So far" panel that lists finished steps with Edit links → footer with Back, Save draft and Next. Tokens: band, surface-card, accent, accent-soft, line, line-strong, danger, muted. Built from: component:stepper, core:breadcrumb, core:badge, core:card, core:input, core:button.
- **Quote band** — Breaks a long report with one voice from the research. A black panel carries a large brand-blue quote mark and a square portrait, beside a grey band holding the pull quote. Anatomy: Ink panel (1/3): blue “ mark at 64px, top left → 120px portrait media frame, top right | Band panel (2/3): Pull quote (2px accent rule, Heading Medium quote, muted attribution). Tokens: --mk-ink, --mk-bg, --mk-accent, --mk-band, --mk-muted, --mk-display, --mk-rc. Built from: component:quote-band.
- **Chapter section** — Opens one numbered chapter of a report: number and name large on the left, the chapter's claim, a findings list and a full-width primary button on the right. Anatomy: 1px ink rule → left: Heading XL number + name, optional media frame | right: Heading Medium title → Body Small summary → mono 'In this chapter' label → list rows with 1px hairlines → large primary button with label left and arrow right. Tokens: --mk-accent-soft (first chapter) or --mk-band (alternate chapters), --mk-ink, --mk-ink2, --mk-muted, --mk-line-strong, --mk-display, --mk-mono, btn lg. Built from: component:chapter-section.
- **Case carousel** — Shows a set of team stories as a horizontally scrolling row of case cards, with previous and next icon buttons. Anatomy: Hairline → mono section label → Heading Medium title with ← → icon buttons right-aligned → scroll track of case cards at 300px each, 16px gap. Tokens: --mk-line-strong, --mk-muted, --mk-display, --mk-accent-soft, --mk-rc, ibtn. Built from: component:case-carousel.
- **Sign-up band** — Asks readers to subscribe for new findings or the data file. It is a centred block on ink with a Heading Small title, one email field and one primary button. Anatomy: Ink band → Heading Small title → Body Small line at 80% → email input (48px) + primary button with arrow, wrapping on narrow screens → 12px consent note. Tokens: --mk-ink, --mk-bg, --mk-display, input, btn. Built from: component:signup-band.
- **Wordmark footer** — Closes a report page on ink with the methodology stats row, the large Nova logo, link columns and the report year set large. Anatomy: Stats row: mono label + Heading XS lead, then inline stat tiles (64px figure, Body Small caption) split by 1px ink2 rules → 64px logo slot on ink → mono-labelled link columns left, year in Display right → hairline → 12px copyright line. Tokens: --mk-ink, --mk-bg, --mk-ink2, --mk-display, --mk-mono, data-logo on ink. Built from: component:wordmark-footer.
