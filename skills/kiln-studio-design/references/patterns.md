# Kiln Studio — Patterns

Part of the Kiln Studio design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for a section or flow: this skill's signature patterns and what each is built from, and the 28 core patterns with their ids (common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications, sign-in and page sections such as hero, feature grid and footer). Every value here comes from the same tokens as `tokens.json`.

## Patterns (core v2.2)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in Kiln Studio and in any other brand. Kiln Studio's own signature patterns follow at the end.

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

### Kiln Studio signature patterns
- **Project index** — List every project as a typographic index that previews the work on hover Anatomy: Full-width rows divided by hairlines → mono number (001) → project title in display type → client and discipline in mono → year right-aligned; on hover the row's rule darkens to ink and a project image preview follows the cursor. Tokens: font-display, font-mono, ink, muted, line, surface-card. Built from: core:list, core:heading, core:text, core:divider, core:image, core:link.
- **Case-study hero with credits** — Open a case study with the project name, one line of context and the people who made it Anatomy: Mono eyebrow (CASE / CLIENT) → display headline spanning 10 columns → one-sentence summary → credits grid in mono (Client, Year, Scope, Team) above a hairline → full-bleed project image. Tokens: font-display, font-mono, ink, body, muted, line. Built from: core:heading, core:text, core:divider, core:image.
- **Numbered process steps** — Explain how the studio works in a few plain steps Anatomy: Four columns divided by vertical hairlines → mono number with slash (01 / LISTEN) → heading-sm title → one short paragraph. Tokens: font-mono, font-display, ink, body, line. Built from: core:heading, core:text, core:divider.
- **Client wall** — Show who the studio has worked with without decoration Anatomy: Grid of equal cells bordered by hairlines → one-colour client wordmark per cell in muted tone → mono caption with sector below the grid. Tokens: line, muted, font-mono, surface-page. Built from: core:image, core:text, core:divider.
- **Contact band** — Close every page with one direct way to start a project Anatomy: Full-width deep green panel → display line in paper colour (Have a project?) → email address as a large paper-coloured link → signal orange #d63d10 primary button with a white label. Tokens: secondary, surface-page, font-display, primary. Built from: core:heading, core:link, core:button.
