---
name: file-sharing-and-permissions-experience
description: "Experience skill: Uploading a file and sharing it with the right access — the best-practice user journey for a project coordinator (29) at a small charity in Workplace software · documents and access control on Web app and mobile app. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "user"
  persona: "Project coordinator (29) at a small charity"
  domain: "Workplace software · documents and access control"
  technology: "Web app and mobile app"
  core: "1.6"
---

# Uploading a file and sharing it with the right access

A user uploads a file, chooses exactly who can view or edit it, and can see and change that access at any time.

**Outcome** — A user shares a file with the intended people at the intended access level on the first try, with zero accidental public links.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Amara, Project coordinator (29) at a small charity

> “I just need to know who can see this before I hit share.”

Shares budgets and partner documents with volunteers and outside funders; works from a shared office laptop and her phone.

**Goals**
- Share a file with the right people quickly
- Give outside partners view-only access
- Remove access when a project ends

**Pains**
- Not knowing whether a link is public
- Access settings buried in menus
- Uploads failing on slow connections without saying so

**Behaviours**
- Shares from her phone between meetings
- Copies links into email and chat
- Checks access only when something goes wrong

**Access needs**
- Dyslexia — prefers short labels and icons with text
- Uses text spacing overrides

---

## Domain — Workplace software · documents and access control

- Default to the most restrictive sensible access: people in the organisation, view only
- Public or anyone-with-the-link access needs an explicit, separate choice and a warning
- Sharing outside the organisation follows admin policy and is logged
- Owners can always see who has access and revoke it
- Files with personal data follow data minimisation (GDPR): share only with people who need them

Vocabulary to use: `owner`, `viewer`, `commenter`, `editor`, `link sharing`, `external guest`

## Technology — Web app and mobile app

Inputs: Drag and drop, File picker, Touch, Keyboard

- Resumable uploads for files up to 5 GB
- Access changes take effect within 10 seconds
- Admin policy can block external sharing

---

## Journey (6 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Upload** | Add a file and see it arrive | `progress` | “Uploading budget-2026.xlsx · 4.2 of 12 MB” |
| 2 | **Choose people** | Pick who should get access | `form + chips` | “Add people or groups” |
| 3 | **Set access** | Choose view, comment or edit | `form` | “Can view · They can open and download, not change” |
| 4 | **Review** | See exactly who will have access | `detail` | “3 people, 1 outside your organisation, can view this file” |
| 5 | **Share** | Send access and know it worked | `confirmation` | “Shared with 3 people. Link copied — only people with access can open it.” |
| 6 | **Manage** | Change or remove access later | `list + filters` | “Remove Jordan's access?” |

### 1. Upload

- Show progress per file with size and time left
- Resume after a dropped connection
- **error:** Upload paused — connection lost. We'll retry when you're back online.
- **loading:** Progress bar with percentage text
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the upload area heading; a native Upload button is the keyboard alternative to drag and drop, and Tab then reaches Pause or Cancel.
  - Announced (A11Y-S1): Progress is a progressbar with text such as “4.2 of 12 MB”; completion is announced politely and a paused upload is announced assertively.
  - Errors (A11Y-E1): The paused-upload message is text beside the file name with a Retry button; the file is not lost and the upload resumes automatically.
  - Time limits (A11Y-W1): No time limit; uploads resume after a lost connection and are not timed out.
  - Language (A11Y-L1): Write sizes with units in full, such as “4.2 of 12 MB”, and say “paused” rather than “stalled”.

### 2. Choose people

- Type names or emails; each becomes a chip
- External emails are marked “Outside your organisation”
- **error:** “sam@” isn't a full email address
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands in the Add people field; typing a name or email turns it into a chip, arrow keys choose from suggestions, and each chip has a Remove button reachable by keyboard.
  - Announced (A11Y-S1): The field is labelled “Add people or groups”; each added chip is announced politely, and external chips read as “Outside your organisation”.
  - Errors (A11Y-E1): The error “sam@ isn't a full email address” is in text beside the field, linked to it, and the typed text is kept for correction.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Use “Outside your organisation” as text with an icon, and avoid terms such as “external principal”.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The person opens Add people or groups.
  - Agent goal: Help the person find the right people quickly without widening access by accident.
  - Agent actions: Says it is an AI assistant that suggests people who usually work on similar files, and that it never decides access. Shows up to five suggestions labelled as from the AI assistant, each with a short reason and an Outside your organisation label where it applies; a suggestion becomes a chip only when the person adds it.
  - Agent tone: Short labels with text, never icons alone.
  - Agent type: Vertical sharing AI assistant; single.
  - Multi-agent handoff: Policy check first, then the AI assistant suggests only people the file can be shared with, then the person adds or ignores them.
  - Goal failure response: Ambiguous input (two people with the same name): show email and team for each. Constraint violation (external sharing blocked): leave external people out and say who can approve an exception. Low confidence: show no suggestions rather than weak ones. Data unavailable: name and email search still works.
  - Failure handover trigger: The person asks for a person: the workspace admin or product support immediately, with the handover context package (file name and people chosen, no file content).
  - Data needs: The directory, the person's sharing history on similar files (names and folders, not contents), admin sharing policy.
  - Agent memory: Procedural: who the person often shares with, viewable and resettable. Short-term: this share.
  - Regulatory classification: Access control and personal data; suggestions only, and access is decided and confirmed by the person.

### 3. Set access

- Access level next to each person, defaulting to view
- Plain description of each level
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first person's access list; each select has a visible label, arrow keys change the level, and Tab goes person to person.
  - Announced (A11Y-S1): Each select is read with the person's name and level, for example “Jordan, Can view”, and the plain description is linked to it.
  - Errors (A11Y-E1): A level that is not allowed is explained in text beside the select, and the previous choice is kept; changes are checked at the Review step before anything is shared.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Describe each level in one short phrase, such as “They can open and download, not change”, and avoid labels like “viewer role”.

### 4. Review

- Summary lists every person, group and link setting
- Warning shown for external or public access
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Review heading; Tab goes through the list of people and link settings, then Back to change anything, then Share.
  - Announced (A11Y-S1): The summary is read as a list, including “3 people, 1 outside your organisation”, and the warning is text with an icon.
  - Errors (A11Y-E1): The review lets the person go back to change access before sharing, and a blocked external share is explained in text, with the choices kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Spell out the counts and say plainly who can do what; avoid words like “propagate” and “inherit”.

### 5. Share

- Optional message to recipients
- Copy link reflects the actual access setting
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus moves to the confirmation heading; Tab reaches the optional message box, then Copy link and Done.
  - Announced (A11Y-S1): “Shared with 3 people” and “Link copied” are announced politely, with the link's actual access setting read out.
  - Errors (A11Y-E1): The optional message box has its own error text beside it if it fails to send, and the message typed is kept; sharing can be undone from Manage.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say who now has access and what the link allows in one sentence, with no jargon.

### 6. Manage

- Filter by external, editors, link access
- Remove access with one action and undo
- **empty:** Only you have access to this file
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Manage heading; Tab goes to the filters, then each person with a Remove access button; removal asks “Remove Jordan's access?” and offers Undo.
  - Announced (A11Y-S1): The filtered count is announced politely; removal is announced as “Access removed” with an Undo button.
  - Errors (A11Y-E1): Removing access needs a confirm step naming the person, then an Undo that restores it; errors sit beside the row and the list is kept.
  - Time limits (A11Y-W1): Undo stays available for at least 20 seconds, and access can always be re-added from the list.
  - Language (A11Y-L1): Name the person and the file in the question, and use “remove access” consistently.

---

## Principles

1. Restrictive by default; wider access is a deliberate step
2. Always show who has access in plain words before sharing
3. External and public access are visually distinct and labelled
4. Every access change is reversible by the owner
5. Upload progress is honest and survives connection drops

## Do / Don't

**Do**
- Name the consequence of each access level
- Warn before sharing outside the organisation
- Offer an expiry date for guest access

**Don't**
- Create public links by default
- Hide the access summary behind a menu
- Use icons alone to show access level

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-K1: Drag and drop has a keyboard alternative, a native Upload button, and every step is operable by keyboard.
- A11Y-S1: Upload progress is a progressbar with a text value, and completion is announced politely.
- A11Y-N1: Access level selects have visible labels and the plain description of each level is linked to the select.
- A11Y-C2: The external warning is text plus an icon, never colour alone.
- A11Y-E3: Sharing shows a Review step before it takes effect, and removing access asks for confirmation and offers Undo.
- A11Y-T1: Selects, chips and remove buttons are at least 24×24px, and 44px on touch.
- A11Y-R1: Text spacing overrides and 200% zoom do not clip labels or hide controls.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Describe access by what people can do: “Can edit — they can change and delete content”
- Warnings are specific: “Anyone with the link can open this, even without an account”
- Confirmation names the count and audience: “Shared with 3 people”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- Suggested people appear only as suggestions labelled as from the AI assistant; nobody gets access unless the person adds them, picks the access level and confirms Share
- The AI assistant never sets or changes access levels, link sharing, guest expiry or ownership, and never suggests public links
- People outside the organisation are labelled in every suggestion, and none are suggested when admin policy blocks external sharing
- Suggestions come from who the person already works with and never reveal files or people the person cannot see
- Uploading and sharing work fully with suggestions turned off

## Edge cases

- Recipient has no account — invite as guest with expiry, per admin policy
- Admin policy blocks external sharing — explain and name who can approve an exception
- File contains personal data flagged by a scan — warn before external sharing
- Owner leaves the organisation — ownership transfers to a named person, not lost
- Duplicate file name in the folder — offer keep both or replace

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Person — name, email, organisation, inside or outside the organisation, account or guest · relates to Access grant, Group · personal data
- Group — name, members · relates to Person, Access grant
- File — name, size, owner, folder, upload status, personal data flag · relates to Access grant, Link setting
- Access grant — file, person or group, level (viewer, commenter, editor), granted by, granted at, expiry · relates to File, Person · personal data
- Link setting — scope (off, people with access, organisation, anyone with the link), set by, set at · relates to File
- Access log — change, by, when, outside the organisation (yes or no) · relates to File, Access grant · personal data
- Sharing policy — external sharing allowed, approved domains, guest expiry default, exception approver · relates to File

### Systems it touches

- File storage — reads files, upload progress; writes files, resumable upload parts · when down: Uploads pause and resume when the connection returns; the person sees the paused state.
- Access control service — reads grants, link settings; writes grants, removals, link settings · when down: No access change is made; the person is told and the share is kept as a draft.
- Directory — reads people, groups, leavers · when down: Full email addresses can still be typed; names don't autocomplete.
- Admin policy service — reads external sharing rules, approved domains · when down: External and public sharing are blocked until policy can be checked.
- Personal data scan — reads file contents; writes personal data flag · when down: External sharing shows a reminder to check for personal data.
- AI assistant service — reads sharing history, directory, policy; writes people suggestions labelled as from the AI assistant · when down: Suggestions are left out; sharing works as normal.

### Roles

- Owner — share and set access levels, see everyone with access, remove access and undo, set guest expiry, transfer ownership
- Editor — change content, share within the limits the owner allows
- Commenter — view and comment
- Viewer — open and download
- External guest — open the file at the level given until expiry
- Workspace admin — set sharing policy, approve exceptions, read access logs, reassign ownership of leavers' files
- AI assistant — suggest people who work on similar files, labelled as suggestions, works at most in Advisory mode; never grants or changes access

### Default targets (the product confirms or replaces them)

- Access change takes effect: within 10 seconds (range 2–10 seconds)
- Largest upload: 5 GB, resumable (range set by plan)
- Correct first share: 95% (range 90–98%)
- Accidental public links: 0 (range 0)
- Upload completion: 99% (range 98–99.9%)
- Time to share: under 30 seconds (range 15–60 seconds)
- Guest access expiry: 30 days (range 1–90 days, per admin policy)
- Access logs kept: the legal minimum for the jurisdiction (range set by law and organisation policy)

### Required inputs and configuration

- Admin sharing policy and approved external domains
- Who approves external sharing exceptions
- Guest expiry default
- Personal data scan rules
- Ownership transfer rule for leavers

---

## Measures

| Measure | Target | How |
|---|---|---|
| Correct first share | ≥ 95% | Shares not changed within 24 h, sampled |
| Accidental public links | 0 | Public links revoked within 1 h of creation |
| Upload completion | ≥ 99% | Started vs finished uploads, including resumes |
| Time to share | < 30 s | Median from upload done to shared |

Research: Usability tests sharing with internal and external recipients; Comprehension test of access-level labels with dyslexic users; Audit of access logs for over-sharing patterns.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.
