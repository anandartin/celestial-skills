# Material-based — Patterns

Part of the Material-based design skill. `SKILL.md` holds the brand's colours, type, components and rules; open this file for common actions, dialogs, forms, empty and loading states, filtering, navigation, notifications and sign-in. Every value here comes from the same tokens as `tokens.json`.

## Patterns (core v2.0)
Compositions of core components for recurring jobs. Each uses only contract tokens, so it renders in Material-based and in any other brand. Material-based's own signature patterns follow at the end.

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

### Material-based signature patterns
- **Top app bar and navigation bar** — Orient people in a mobile app Anatomy: 64px top app bar with a title-large heading and up to three action icons; content in cards or a list; an 80px bottom navigation bar with 3–5 destinations, the active one in a #e8def8 pill indicator.. Tokens: surface, surface-container, secondary-container, on-surface. Built from: component:top-app-bars, component:navigation-bar.
- **FAB for the primary action** — Make the main action always reachable Anatomy: A 56px #eaddff button with 16px corners, bottom right, 16px from the edges, holding a 24px icon (extended FAB adds a label).. Tokens: primary-container, on-primary-container. Built from: component:fab.
- **List–detail** — Browse and read without losing place Anatomy: List pane and detail pane side by side on expanded windows; on compact the detail opens full screen with a back arrow in the top app bar.. Tokens: surface, surface-container-low, outline-variant. Built from: component:lists, component:top-app-bars.
- **Dialog and snackbar** — Confirm a decision, then report the result Anatomy: A 28px-corner dialog with headline-small title, one paragraph and right-aligned text buttons; after confirming, a #322f35 snackbar with one #d0bcff action at the bottom.. Tokens: surface-container-high, inverse-surface, inverse-primary. Built from: component:dialog-m3, component:snackbar-tooltips.
