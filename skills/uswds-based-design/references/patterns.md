# USWDS-based — Patterns

Part of the USWDS-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications and sign-in. Every value here comes from the same tokens as `tokens.json`.

## Patterns (core v2.1)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in USWDS-based and in any other brand. USWDS-based's own signature patterns follow at the end.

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

### USWDS-based signature patterns
- **Official site banner** — Tell people the site is official and secure before they share anything Anatomy: A 13px line on the light-grey band naming who runs the site → a ‘how you know’ toggle that opens two notes (official address, secure connection) with outlined icons → the site header with the active item underlined in a 4px primary bar. Tokens: surface-band, ink, accent, line. Built from: core:accordion, core:link.
- **Step indicator** — Show where people are in a long form and how much is left Anatomy: Segments in a row (finished in the darkest primary, current in primary, to-do in grey) with labels under them → a numbered circle, ‘of 4’ and the step heading in Merriweather → one line on what this step needs. Tokens: accent, primary-darker, line, ink-muted. Built from: core:progress-indicator.
- **Summary box** — Put the few things people must do first in one place Anatomy: A pale info fill with a 1px info border → a Merriweather heading → a short list of links (visited links in purple). Tokens: info-lighter, info accent, link, visited link. Built from: core:link.
- **Alert with a left bar** — Say something important about the page without blocking it Anatomy: A light fill in the status colour with an 8px bar on the left → icon → a Merriweather heading → one sentence; the text stays ink, never the status colour. Tokens: info / warning / success / error accents and their light fills, ink. Built from: core:alert.
