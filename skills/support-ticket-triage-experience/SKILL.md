---
name: support-ticket-triage-experience
description: "Experience skill: Triaging support tickets with AI suggestions and agent review — the best-practice workflow for a support agent (31); team lead hana; specialist team on call in Customer support · operations on Web app (agent workspace). Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "workflow"
  persona: "Support agent (31); team lead Hana; specialist team on call"
  domain: "Customer support · operations"
  technology: "Web app (agent workspace)"
  core: "1.6"
---

# Triaging support tickets with AI suggestions and agent review

Incoming tickets are categorised and prioritised with AI suggestions, agents confirm or correct them, and urgent cases reach the right team fast.

**Outcome** — Urgent tickets reach the right team within 15 minutes, and AI suggestions are reviewed by an agent before any customer-facing action.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Chidi, Support agent (31); team lead Hana; specialist team on call

> “Help me sort the queue faster, but don't let a machine tell a customer something wrong.”

Works a shared inbox of 300 tickets a day across email and chat; uses a screen reader part-time to reduce eye strain.

**Goals**
- Clear urgent tickets first
- Route tickets to the right team first time
- Reply with accurate, approved answers

**Pains**
- Mislabelled tickets bouncing between teams
- Urgent issues buried in the queue
- Suggested replies that sound wrong

**Behaviours**
- Scans subjects and first lines
- Merges duplicates
- Uses saved replies for common issues

**Access needs**
- Uses a screen reader part-time
- Keyboard-only during long shifts

---

## Domain — Customer support · operations

- Customer-facing replies are sent by an agent; AI may draft but not send
- Security, safety and legal issues always route to a human specialist
- Personal data in tickets is masked in AI prompts where not needed and retained per policy (GDPR)
- Service-level targets are measured from ticket arrival, not from triage
- AI suggestions and agent corrections are logged for quality review

Vocabulary to use: `ticket`, `queue`, `priority`, `category`, `routing`, `service level`

## Technology — Web app (agent workspace)

Inputs: Keyboard, Screen reader, Pointer

- AI suggestion available within 3 seconds of arrival
- Integrates with email, chat and the knowledge base
- Works if the AI service is down

---

## Journey (5 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Arrive** | New tickets land with suggestions | `inbox` | “Suggested: Billing · High (82%)” |
| 2 | **Review** | Agent confirms or corrects | `AI approval` | “Confirm Billing · High?” |
| 3 | **Route** | Send to the right team or keep | `form + chips` | “Route to Payments team · 12 in queue” |
| 4 | **Respond** | Reply using a reviewed draft | `form` | “Draft reply based on “Refund timing” article — check before sending” |
| 5 | **Monitor** | Lead watches queue health and accuracy | `table + export` | “Urgent within 15 min: 96% · AI overrides: 14%” |

### 1. Arrive

- Suggested category and priority shown with confidence
- Urgent signals such as outage or safety words raise priority
- **empty:** Queue clear — nothing waiting
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus stays on the current ticket; the queue is a list with row headers, and new tickets are added without moving focus.
  - Announced (A11Y-S1): Announces the new ticket count politely, such as '3 new tickets', not one by one; the empty state is plain text.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Write the suggestion in words, such as 'Billing, high priority, 82 percent'.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: A ticket arrives.
  - Agent goal: Suggest category, priority and team quickly.
  - Agent actions: Shows suggestions with confidence on each ticket, labelled as AI suggestions, and flags possible duplicates.
  - Agent tone: Compact.
  - Agent type: Vertical triage AI agent; orchestrated with a duplicate-detection specialist.
  - Multi-agent handoff: Intake → classifier → duplicate detector → suggestions shown.
  - Goal failure response: Low confidence (below 70%): show the top two categories. Data unavailable: the ticket arrives without suggestions, marked not triaged.
  - Failure handover trigger: Outage language with low confidence → the team lead immediately.
  - Data needs: Ticket text, customer tier, past tickets.
  - Agent memory: Short-term; procedural: team corrections.
  - Regulatory classification: Minimal risk; suggestions are identified as AI.

### 2. Review

- Accept, change or reject in one keystroke
- Show the words that drove the suggestion
- **error:** Suggestions unavailable — triage manually; tickets are still in order of arrival
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the Confirm button; C confirms and E edits with shortcuts that can be remapped.
  - Announced (A11Y-S1): Announces 'Confirm Billing, High?' with the confidence in text; the suggestion outage is assertive.
  - Errors (A11Y-E1): If suggestions fail, text says to triage manually and tickets stay in arrival order; the agent's choices are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Show confidence as '82 percent' in text and say 'suggested' not 'predicted'.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The support agent opens a ticket.
  - Agent goal: Confirm or correct the suggestion fast.
  - Agent actions: The support agent confirms or corrects category and priority in one action; corrections are logged to calibrate the model.
  - Agent tone: Neutral.
  - Agent type: Vertical triage AI agent; single.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Rejected twice in a day for one category: that category falls back to manual triage and the lead is told.
  - Failure handover trigger: Repeated corrections → the team lead reviews with the AI owner.
  - Data needs: Suggestion, correction history.
  - Agent memory: Procedural: correction patterns.
  - Regulatory classification: Minimal risk.

### 3. Route

- Team chips with current queue length
- Routing reason recorded
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the team select; the chips are a radio group and the queue count is read with it.
  - Announced (A11Y-S1): Announces 'Route to Payments team, 12 in queue' politely after choosing.
  - Errors (A11Y-E1): Routing is reversible from the ticket's history; the chosen team stays if routing fails.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Use plain team names and write queue counts in words.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: Category and priority are confirmed.
  - Agent goal: Get the ticket to the right team.
  - Agent actions: Suggests a team with its queue length; the support agent routes or keeps the ticket.
  - Agent tone: Brief.
  - Agent type: Vertical routing specialist.
  - Multi-agent handoff: Triage AI agent → routing specialist → queue.
  - Goal failure response: Target queue unavailable: suggest the next team and say why.
  - Failure handover trigger: An urgent ticket not accepted within 15 minutes → the team lead.
  - Data needs: Team rota, queue lengths, skills.
  - Agent memory: Short-term.
  - Regulatory classification: Minimal risk.

### 4. Respond

- Draft links to knowledge base sources
- Agent edits and sends; nothing auto-sends
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the reply text area; the draft is editable and Send is last, after a visible review note.
  - Announced (A11Y-S1): Announces the draft source, 'based on Refund timing article', then the text; 'Sent' is announced politely.
  - Errors (A11Y-E1): The draft must be checked before sending; text next to the field notes this, and edits are kept if sending fails.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Keep reply drafts in plain language and check refund timings are stated in full.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The support agent starts a reply.
  - Agent goal: Give a reviewed starting point for the reply.
  - Agent actions: Drafts a reply from a named knowledge-base article, labelled as a draft; the support agent edits and sends — customer-facing text never goes out without them.
  - Agent tone: Matches the brand's support voice.
  - Agent type: Vertical reply drafter with a knowledge-base retriever.
  - Multi-agent handoff: Retriever finds the article → drafter writes → support agent edits.
  - Goal failure response: No matching article: say so instead of inventing an answer. Low confidence: mark the draft as needing extra checking.
  - Failure handover trigger: Complaint, legal issue or refund dispute → the specialist team.
  - Data needs: Knowledge-base articles, ticket history.
  - Agent memory: Short-term.
  - Regulatory classification: Minimal risk; generated text reviewed before sending.

### 5. Monitor

- Service levels by priority and team
- Suggestion accuracy and override rate
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; the table has headers and an export button.
  - Announced (A11Y-S1): Announces the heading, then 'Urgent within 15 minutes: 96 percent, AI overrides 14 percent' as text.
  - Errors (A11Y-E1): No input on this step.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say 'overrides' as 'changed by an agent' on first use.
- **Agent and system (HAI):**
  - Agent mode: Assistive
  - Trigger / cue: The team lead opens the queue dashboard.
  - Agent goal: Show queue health and AI accuracy.
  - Agent actions: Shows urgent-within-15-minutes rate, AI override rate and spikes, and flags spikes to the lead.
  - Agent tone: Factual.
  - Agent type: Generalist reporting AI agent.
  - Multi-agent handoff: None at this step.
  - Goal failure response: Stale metrics: show the time of the last update.
  - Failure handover trigger: Override rate above the threshold → the lead reviews the triage model with the AI owner.
  - Data needs: Ticket events, overrides, timings.
  - Agent memory: None beyond the session.
  - Regulatory classification: Minimal risk.

---

## Principles

1. Agents decide; AI suggests with visible reasoning and confidence
2. Urgent and safety issues are never left to automation alone
3. Triage works the same when AI is unavailable
4. Every correction improves measurement, not blame
5. Queue order and service levels are transparent

## Do / Don't

**Do**
- Show why a ticket was flagged urgent
- Let agents correct suggestions in one step
- Track override rate by category

**Don't**
- Auto-send AI replies to customers
- Hide low-confidence suggestions' confidence
- Route security reports to general queues

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-P1: The queue is a table or list with row headers; new tickets are announced by count, not one by one.
- A11Y-K1: All triage actions have keyboard shortcuts that can be remapped (WCAG 2.1.4).
- A11Y-C2: Confidence is shown as a text percentage, not just a colour bar (WCAG 1.4.1).
- A11Y-F1: Focus stays on the current ticket when the queue updates (WCAG 3.2.2).
- A11Y-E3: Replies are checked before sending and routing can be changed afterwards.
- A11Y-S1: Suggestion outages are announced assertively and triage continues manually.
- A11Y-H1: Help and the shortcut list are in the same place on every step.

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Label AI output: “Suggested”, never presented as decided
- Customer replies use plain language and the customer's name; no internal codes
- Routing notes say why: “Routed to Payments — refund over 30 days”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- Every suggestion shows its confidence and is labelled as an AI suggestion
- No customer-facing reply is sent without the support agent's action
- Corrections are logged and used to calibrate; a category that keeps being corrected falls back to manual triage
- Urgent tickets that aren't accepted within 15 minutes go to the team lead
- Drafts name the article they come from and never invent an answer

## Edge cases

- Customer reports a safety or security issue — bypass the queue to a specialist immediately
- Ticket in a language the agent doesn't read — offer machine translation labelled as such, and route to a speaker if available
- Spike from an outage — group related tickets and post a status update with lead approval
- AI confidently wrong on a category — agent correction logged and reviewed weekly
- Abusive message — agent protection tools and escalation to lead

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Ticket — channel, subject and text, customer, arrived at, category, priority, status, language · relates to Customer, Suggestion, Routing, Reply · personal data
- Customer — name, customer tier, past tickets · relates to Ticket · personal data
- Suggestion — category, priority, team, confidence, words that drove it, possible duplicates · relates to Ticket, Correction
- Correction — suggested value, confirmed value, corrected by, time · relates to Suggestion · personal data
- Routing — team, reason, routed by, routed at, accepted at · relates to Ticket, Team
- Team — name, skills, rota, queue length · relates to Routing · personal data
- Reply — draft text, source article, edited text, sent by, sent at · relates to Ticket, Knowledge article · personal data
- Knowledge article — title, content, owner, last reviewed · relates to Reply
- Audit event — actor (AI agent or person), action, model version, confidence, outcome, time · relates to Suggestion, Routing, Reply · personal data

### Systems it touches

- Email and chat channels — reads incoming messages; writes replies sent by a support agent (person) only · when down: Tickets wait in the channel; show the delay and process them in arrival order when back.
- Ticketing system — reads tickets, past tickets, customer tier; writes category, priority, routing, status · when down: Support agents can't work tickets; show a status notice and keep drafts locally.
- AI classification service — reads suggestions, confidence · when down: Tickets arrive without suggestions, marked not triaged, in order of arrival; triage works by hand.
- Knowledge base — reads articles · when down: No draft; the support agent writes the reply or uses saved replies.
- Team rota and queue service — reads teams, skills, queue lengths · when down: Support agents route by hand; urgent tickets go to the team lead.
- Reporting and dashboard — reads ticket events, overrides, timings · when down: Show the time of the last update; never show stale metrics as current.
- Machine translation service — reads translations · when down: Route to a speaker of the language if available.

### Roles

- Support agent (person) — confirm or correct category and priority, route or keep tickets, edit and send replies, merge duplicates
- Team lead — watch queue health and AI accuracy, take urgent tickets not accepted in 15 minutes, approve outage status updates, switch a category to manual triage
- Specialist team — handle security, safety, legal, complaints and refund disputes
- AI owner — review the triage model with the lead when override rates rise
- Customer — send tickets, receive replies sent by a support agent
- AI triage agent — suggest category, priority and team with confidence, flag duplicates and urgent signals, draft replies from a named article, highest mode: Advisory — never sends to customers

### Default targets (the product confirms or replaces them)

- AI suggestion available after arrival: within 3 seconds (range 1–5 seconds)
- Urgent ticket to the right team: within 15 minutes, 95th percentile (range 10–30 minutes)
- Unaccepted urgent ticket to the team lead: at 15 minutes (range 10–30 minutes)
- First-time correct routing: 90% or more (range 85–95%)
- AI override rate review trigger: above 25% for a category (range 15–35%)
- Workspace availability: 99.9% (range 99.5–99.99%)
- Ticket and audit record retention: per the organisation's policy and the legal minimum for the jurisdiction (range set by data protection law and policy)

### Required inputs and configuration

- Categories, priorities and what counts as urgent
- Teams, skills and rota
- Service-level targets per priority
- Confidence threshold for showing two options (default 70%)
- Override rate that triggers review
- Topics that always go to a specialist (security, safety, legal)
- Which personal data is masked in AI prompts
- Ticket and audit record retention period

---

## Measures

| Measure | Target | How |
|---|---|---|
| Urgent routing time | ≤ 15 min | Arrival to correct team, 95th percentile |
| First-time correct routing | ≥ 90% | Tickets not re-routed |
| AI override rate | Tracked; review if > 25% | Suggestions changed by agents, per category |
| Customer satisfaction | ≥ 4.3 / 5 | Post-resolution survey |

Research: Shadowing agents during peak shifts; Offline evaluation of suggestion accuracy on labelled tickets; Usability tests with screen reader users in the agent workspace.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.
