---
name: account-deletion-and-export-experience
description: "Experience skill: Downloading your data and closing your account — the best-practice customer journey for a night-shift nurse (61), leaving a service she no longer uses in Privacy rights on Web app settings and account area. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Night-shift nurse (61), leaving a service she no longer uses"
  domain: "Privacy rights"
  technology: "Web app settings and account area"
  core: "1.6"
---

# Downloading your data and closing your account

A customer downloads a copy of their data in a readable format and closes their account, knowing exactly what is deleted, what is kept by law, and how long they have to change their mind.

**Outcome** — Every export and deletion request completes within the legal deadline (target 100%; any request past 80% of the deadline alerts the team), and 90% of people say they understood what would happen before confirming.

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Grace, Night-shift nurse (61), leaving a service she no longer uses

> “I want my photos back and then I want it gone. Don't make me hunt for the button or argue with me.”

Has a decade of photos and messages in the account; switching services and tidying her digital life after a data breach elsewhere.

**Goals**
- Get a complete copy of her photos and messages
- Close the account for good
- Know nothing is left that could be breached

**Pains**
- Delete options buried several menus deep
- Guilt-trip screens and repeated “are you sure?” prompts
- Exports in formats she can't open

**Behaviours**
- Does admin tasks after night shifts, when tired
- Reads the small print
- Keeps confirmation emails as proof

**Access needs**
- Tired and low on attention — needs clear, short steps
- Varifocal glasses — prefers larger text

---

## Domain — Privacy rights

- Right of access and data portability (GDPR Articles 15 and 20): provide the data in a common, machine-readable format within one month
- Right to erasure (Article 17): delete personal data unless a legal duty requires keeping some, and say which data and for how long
- Confirm identity before releasing an export or deleting; do not ask for more data than needed to confirm
- Offer a grace period (e.g. 14 days) before permanent deletion, with a one-tap cancel
- Cancel active subscriptions and explain any refund before closing the account

Vocabulary to use: `export`, `archive`, `close account`, `grace period`, `retained records`, `subscription`

## Technology — Web app settings and account area

Inputs: Mouse and keyboard, Touch, Email link

- Exports prepared asynchronously; large archives split into parts under 2 GB
- Download links expire after 7 days and require sign-in
- Deletion runs across backups within the stated period

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Privacy hub** | Find export and close options in one place | `detail` | “Download your data or close your account” |
| 2 | **Export** | Choose what to export and request it | `form + chips` | “We'll email you when your download is ready — usually within a few hours” |
| 3 | **Download** | Get the archive safely | `table + export` | “3 files ready · 4.2 GB total · available until 2 November” |
| 4 | **Close account** | Understand the consequences and confirm | `form` | “Your account will close on 8 November. Until then you can cancel by signing in.” |
| 5 | **Closed** | Have proof and a way back during the grace period | `confirmation` | “Request received · Reference DL-48213” |

### 1. Privacy hub

- Reachable from Settings in two taps
- Explain both options side by side
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the page heading; the two options are separate links or buttons in reading order, each reachable in a single Tab.
  - Announced (A11Y-S1): Announces the page title and heading, then the two options as a short list with their names and descriptions.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Describe each option in one short sentence and say 'close your account' rather than 'deactivate' or 'terminate'.

### 2. Export

- Everything selected by default; categories can be unticked
- Formats named in plain words (photos as JPG, messages as HTML and JSON)
- **error:** Something went wrong preparing part 2. We're retrying and will email you.
- **loading:** Preparing your archive…
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first category checkbox; Tab and Space toggle each category, and the request button comes last in order.
  - Announced (A11Y-S1): Announces the step heading, each category as checked or not checked, and politely 'Preparing your archive' when requested; the part 2 failure is announced assertively.
  - Errors (A11Y-E1): If part 2 fails, the message sits beside the archive status in text, and the ticked categories and formats stay as chosen; no data is lost.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Name formats in plain words, such as photos as JPG, and say 'a few hours' alongside the email promise.

### 3. Download

- List parts with sizes and expiry
- Require a fresh sign-in before download
- **empty:** Your archive has expired. Request a new one.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; the table of parts is read by row with size and expiry, and each download button is a real link in order.
  - Announced (A11Y-S1): Announces the heading, then '3 files ready, 4.2 gigabytes total, available until 2 November' as text; the status is polite, not colour only.
  - Errors (A11Y-E1): If the archive has expired, the message and the request-a-new-one button sit together; a fresh sign-in prompt keeps the person's place and allows paste and password managers.
  - Time limits (A11Y-W1): Download links expire after 7 days; the expiry date is written in full on the page and in the email, and a new archive can be requested at any time.
  - Language (A11Y-L1): Write sizes as '4.2 gigabytes' and dates in full, such as 2 November, never only 'in 3 days'.

### 4. Close account

- List what is deleted, what is kept and why, and the grace period
- One confirmation, with password re-entry; no guilt copy
- **error:** You have an active subscription. We'll cancel it and refund £3.20 for unused days.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; the consequences list is read first, then the confirm checkbox and the Close account button, with Cancel before it. Signing in to cancel works with paste, password managers and passkeys; there is no puzzle or memory test.
  - Announced (A11Y-S1): Announces the heading, then the consequences as a list, then the confirm control; the subscription message is announced politely, not as an alert.
  - Errors (A11Y-E1): The subscription notice is text above the button, naming the £3.20 refund; closing needs a separate confirm control and can be cancelled by signing in until 8 November.
  - Time limits (A11Y-W1): The 8 November closing date is written in full on the page and in the email; the grace period can be used to cancel at any time.
  - Language (A11Y-L1): Say plainly what is deleted and what is kept, and write '£3.20 refund for unused days' in full.

### 5. Closed

- Confirmation email with reference and dates
- Final notice sent when deletion completes
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the confirmation heading; the reference and a Cancel closure link follow in order.
  - Announced (A11Y-S1): Announces 'Request received' as the heading, then the reference DL-48213 as plain text that can be copied.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): The grace period ends on 8 November; the date is written in full and repeated in the confirmation email.
  - Language (A11Y-L1): Spell out the reference in groups and say how to cancel in one short sentence.

---

## Principles

1. Leaving is as easy as joining
2. Say plainly what is deleted, what is kept, and for how long
3. Offer a copy of the data before closing
4. One confirmation, no pressure tactics
5. Proof of every request, by email

## Do / Don't

**Do**
- Suggest exporting before closing, once
- Show the legal reason for any retained records
- Send a final message when deletion is complete

**Don't**
- Use confirmshaming or repeated retention offers
- Require a phone call to close an account
- Release an export without re-confirming identity

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: The close-account control is a native button reachable by keyboard and meets WCAG 2.2 AA.
- A11Y-K1: The consequence list is a semantic list that is read before the confirm button in focus order.
- A11Y-L1: Download sizes and expiry dates are written as text, not icons, with dates in full.
- A11Y-S1: Export status (preparing, ready, expired) is announced politely and is never shown by colour alone.
- A11Y-E3: Closing the account needs an explicit confirm control and can be cancelled by signing in until the stated date.
- A11Y-W1: Download and closing dates are stated in text and email; no step expires without a written date.
- A11Y-R1: At 200% zoom and 320px width the hub, table and form reflow without horizontal scrolling.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Neutral, factual tone: “Your account will close on 8 November”
- Name retained data precisely: “We keep invoices for 6 years because tax law requires it”
- Avoid euphemisms: say “delete” and “close”, not “deactivate” unless it is reversible

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- No AI assistant takes part: privacy-rights requests are handled consistently and every step is audited
- A person reviews any request flagged as a possible account takeover

## Edge cases

- Request made from a session that may be compromised — require re-authentication and notify all contact methods
- Account holds shared content (group albums) — explain what others keep and offer to transfer ownership
- Outstanding balance or legal hold — explain what blocks deletion and what can still be removed now
- Person signs in during the grace period — ask whether to cancel the closure, never assume
- Export larger than storage on their device — split into parts and say the size up front

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Account holder — name, contact methods, sign-in methods · relates to Export request, Closure request · personal data
- Data category — name, size, export format, retained by law, retention reason, retention period · relates to Export request, Closure request · personal data
- Export request — reference, categories, status, parts, expiry date, requested date · relates to Account holder, Data category · personal data
- Closure request — reference, requested date, grace period end, status, cancelled date, deletion completed date · relates to Account holder, Subscription · personal data
- Subscription — plan, status, refund amount · relates to Closure request · personal data
- Shared content — item, other members, new owner · relates to Closure request · personal data
- AI assistant memory — conversation history, saved preferences · relates to Account holder, Export request, Closure request · personal data

### Systems it touches

- Identity and sign-in service — reads re-authentication result · when down: Downloads and closure wait; the person is told and the legal clock is still tracked.
- Data export service — reads all data categories; writes archive parts · when down: The request is queued and retried; the person is emailed when it is ready.
- Deletion service — reads closure requests, legal holds; writes deletions across live data and backups · when down: The closure date is kept and deletion runs when it is back, inside the legal deadline.
- Billing system — reads subscription, balance; writes cancellation, refund · when down: Closure is not confirmed until the subscription and refund are shown exactly.
- Notification service — reads request status; writes confirmation email, final deletion notice, alerts to all contact methods · when down: Messages are queued; the reference shows on screen.

### Roles

- Account holder — request an export, download after signing in, close the account, cancel closure during the grace period
- Privacy team — review requests flagged as possible account takeover, handle legal holds and disputes, receive handovers
- AI assistant — explain export and closure, prepare the export request for the person to confirm, explain what is kept and why, hand over to a person, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- AI assistant response time: under 3 seconds (range 1–5 seconds)
- Export and deletion completed: within the legal deadline for the jurisdiction, alert at 80% of it (range set by law)
- Export ready: within a few hours (range 1–48 hours)
- Download link valid: 7 days (range 3–14 days)
- Grace period before deletion: 14 days (range 7–30 days)
- Retained records: the legal minimum for the jurisdiction, then deleted (range set by law)

### Required inputs and configuration

- Data categories and export formats
- Retained record types with legal reasons and periods
- Grace period length
- Subscription cancellation and refund rules
- Legal deadline for rights requests in the jurisdiction
- Account-takeover signals and the review route
- Privacy team contact

---

## Measures

| Measure | Target | How |
|---|---|---|
| Deadline compliance | 100% < 30 days | Request → export delivered / deletion complete |
| Comprehension | ≥ 90% | Post-task check: “What will be kept?” answered correctly |
| Export success | ≥ 95% | Archives that open without errors, sampled |
| Closure without contact | ≥ 90% | Closures completed with no support ticket |

Research: Comprehension testing of the consequences screen with tired, end-of-shift participants; Privacy and legal review of retention statements; Archive usability test: can people open and find their items in the export.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.
