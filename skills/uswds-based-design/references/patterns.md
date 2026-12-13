# USWDS-based — Patterns

Part of the USWDS-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for a section or flow: this skill's signature patterns and what each is built from, and the 28 core patterns with their ids (common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications, sign-in and page sections such as hero, feature grid and footer). Every value here comes from the same tokens as `tokens.json`.

## Patterns (core v2.2)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in USWDS-based and in any other brand. USWDS-based's own signature patterns follow at the end.

### Navigation
Id `pattern:core-navigation` · made of side-navigation, header, logo, breadcrumb, tabs, drawer.
- **App shell:** side navigation with the logo on top and 4–7 destinations (icon and label), one marked current (`aria-current="page"`); content on the right under a page title.
- **Breadcrumb and tabs** show the same current location as the navigation; they never disagree.
- **Mobile:** a top bar (menu · title · one action); destinations move into a drawer or a bottom bar of up to 5 items.

### Forms
Id `pattern:core-forms` · made of input, textarea, select, checkbox, radio, button, progress-indicator, alert, text.
- One column, labels above fields, helper text below, one primary action at the end with the secondary beside it.
- Validate on blur and on submit, never while typing. The error sits under the field in text with an icon, the border turns to the error colour, and the typed value is kept.
- **Multi-step:** a step indicator (done · current · upcoming), one task per step, Back never loses answers, and the last step reviews everything before submit.

### Search
Id `pattern:core-search` · made of search, modal, list, tags, text.
- **Command palette** (⌘K / Ctrl+K): one input, results grouped by type with the match highlighted; ↑ ↓ to move, Enter to open, Esc to close.
- **Results list:** a search field with removable filter chips, a result count, and an empty result that says what to change.

### Tables
Id `pattern:core-tables` · made of table, search, tags, badge, dropdown-menu, checkbox, pagination, button.
- Dense and scannable: the first cell is the record, numbers right-aligned, status as a badge with text, row actions in a trailing menu.
- Sortable headers announce their sort order; search and filters sit above; bulk actions appear only after a selection.

### Global header
Id `pattern:core-global-header` · made of header, logo, search, icon-button, avatar, dropdown-menu.
- Product switcher, current area, search (⌘K), help, notifications and account — in the same order on every page.

### Common actions
Id `pattern:core-common-actions` · made of button, dropdown-menu, button-group, text.
- Primary action on the right; the rest in an overflow menu in the order edit, duplicate, export, then destructive last and separated, with "…" when it asks to confirm.
- Bulk actions replace the toolbar only while something is selected and always say how many ("3 selected").

### Sign-in
Id `pattern:core-sign-in` · made of heading, input, button, link, alert.
- Passkey first, then email and password with Show; paste and password managers work; no memory or puzzle tests.
- An error never says which of email or password was wrong; the email stays filled in; after repeated failures offer a sign-in link.

### Filtering
Id `pattern:core-filtering` · made of accordion, checkbox, tags, button, text.
- A filter panel with counts next to each option and a button that says how many results it will show.
- Applied filters are removable chips with Clear all, and the result count is written out ("Showing 170 of 212").

### Dialogs
Id `pattern:core-dialogs` · made of modal, heading, text, button.
- Only when the person must decide or must know now: one purpose, a title that says it, Escape closes and focus returns.
- Form dialogs for short input on one object; passive dialogs for information with one next step; confirmations only for what can't be undone.

### Disclosures
Id `pattern:core-disclosures` · made of accordion, button, icon.
- "Show more" names what it reveals and becomes "Show less" in place; expandable rows open under their row with a chevron and aria-expanded.

### Empty states
Id `pattern:core-empty-states` · made of icon, image, heading, text, button.
- First use teaches by doing; **no results** repeats the search, suggests a fix and offers to clear filters; **couldn't load** says what failed and offers Try again; **no access** names who can grant it.

### Loading
Id `pattern:core-loading` · made of skeleton, progress-bar, spinner, text.
- Skeletons keep the final layout so nothing jumps; long work shows real progress and an estimate and lets the person keep working.

### Notifications
Id `pattern:core-notifications` · made of popover, list, badge, button, icon-button.
- One notification centre: unread items are bold with a dot and the count is written out; Mark all as read; each item opens where it happened.

### Disabled and read-only
Id `pattern:core-disabled-read-only` · made of button, input, text, tooltip.
- Disabled controls always show the reason next to them; read-only values are selectable text with one clear Edit.

### Text toolbar
Id `pattern:core-text-toolbar` · made of button-group, icon-button, tooltip.
- Grouped formatting buttons with names; pressed styles look and announce pressed (aria-pressed); arrow keys move along the toolbar.

### Onboarding
Id `pattern:core-onboarding` · made of heading, text, button, progress-indicator, list, card.
- **Welcome:** a greeting by name and one decision (template, import or blank).
- **Checklist:** 3–5 tasks with a progress count ("2 of 4"); each task opens where it is done.
- **First-run empty state:** an icon, one sentence on what goes here, one primary action — teach by doing.

### Feedback
Id `pattern:core-feedback` · made of toast-notification, alert, modal, button.
- **Toast** for something that happened (dismisses itself, with Undo where possible); **alert** for something that needs attention (stays until resolved).
- **Confirmation** only for what can't be undone: name the thing and the consequence ("Delete “Atlas”? This removes 42 issues"), and the destructive button names the action.
- Status always pairs colour with an icon and words.

### AI interactions
Id `pattern:core-ai-interactions` · made of textarea, ai-label, ai-states, decision-card, progress-bar, button.
- A prompt that invites a job, a streamed answer that cites its sources, and 2–3 suggestions to continue.
- Anything irreversible stops at an **approval step** — what will happen, why, and the data it touches — with Approve, Edit and Reject. Never act first.
- Long runs show progress; the person's prompt stays editable.

### Page sections
Core patterns templates are made of. A template places them (`data-pattern="pattern:core-<name>"`) or places components directly; every visible piece belongs to one or the other.
- **Page header** (`pattern:core-page-header`): The title of a screen with its context and its main action. Made of heading, text, breadcrumb, button. Used in app screens and dashboards.
- **Hero** (`pattern:core-hero`): The opening of a page: one message, one action, an optional picture. Made of heading, text, button, image. Used in web and mobile screens, marketing layouts, posters.
- **Feature grid** (`pattern:core-feature-grid`): Three to six features side by side, each an icon, a heading and a sentence. Made of card, icon, heading, text. Used in web screen, marketing layouts.
- **Stats row** (`pattern:core-stats-row`): Two to four key figures in a row, each with its change written out. Made of stat-card. Used in dashboards, the web screen, whitepapers.
- **Chart panel** (`pattern:core-chart-panel`): A chart in a card, with its title, period and legend. Made of card, heading, line-chart, bar-chart, donut-chart, legend, dropdown-menu. Used in dashboards, presentations.
- **Data table section** (`pattern:core-data-table`): A titled table with search, filters and paging. Made of heading, search, tags, table, pagination, button. Used in dashboards, articles, whitepapers.
- **Form section** (`pattern:core-form-section`): A titled group of fields with a short explanation. Made of heading, text, pattern:core-forms. Used in sign-up and settings screens.
- **Call-to-action band** (`pattern:core-cta-band`): A full-width band that asks for one action. Made of heading, text, button. Used in marketing layouts, banners.
- **Article body** (`pattern:core-article-body`): Long-form text at a reading measure, with quotes and pictures. Made of heading, text, quote, image, divider. Used in articles, whitepapers.
- **Footer** (`pattern:core-footer`): The end of a page: the logo, links and the small print. Made of logo, link, text, divider. Used in web screen, marketing layouts, documents.

### USWDS-based signature patterns
- **Official site banner** — Tell people the site is official and secure before they share anything Anatomy: A 13px line on the light-grey band naming who runs the site → a ‘how you know’ toggle that opens two notes (official address, secure connection) with outlined icons → the site header with the active item underlined in a 4px primary bar. Tokens: surface-band, ink, accent, line. Built from: core:accordion, core:link.
- **Step indicator** — Show where people are in a long form and how much is left Anatomy: Segments in a row (finished in the darkest primary, current in primary, to-do in grey) with labels under them → a numbered circle, ‘of 4’ and the step heading in Merriweather → one line on what this step needs. Tokens: accent, primary-darker, line, ink-muted. Built from: core:progress-indicator.
- **Summary box** — Put the few things people must do first in one place Anatomy: A pale info fill with a 1px info border → a Merriweather heading → a short list of links (visited links in purple). Tokens: info-lighter, info accent, link, visited link. Built from: core:link.
- **Alert with a left bar** — Say something important about the page without blocking it Anatomy: A light fill in the status colour with an 8px bar on the left → icon → a Merriweather heading → one sentence; the text stays ink, never the status colour. Tokens: info / warning / success / error accents and their light fills, ink. Built from: core:alert.
