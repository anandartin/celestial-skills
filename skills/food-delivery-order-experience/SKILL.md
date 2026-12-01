---
name: food-delivery-order-experience
description: "Experience skill: Ordering a meal for delivery with dietary and allergen needs — the best-practice customer journey for a parent (36), ordering dinner for a family of four in Food delivery on Native mobile app (iOS / Android) and web. Use when designing, building, reviewing or writing copy for any step of this journey. Brand-agnostic: pair with any Celestial design skill for the look. Also use it for decks, research readouts, specs and documents about this journey. Outputs: PowerPoint / Keynote / Google Slides decks, Word and Google Docs documents, PDF reports, emails, social posts, charts and diagrams."
metadata:
  type: "experience"
  journey: "customer"
  persona: "Parent (36), ordering dinner for a family of four"
  domain: "Food delivery"
  technology: "Native mobile app (iOS / Android) and web"
  core: "1.6"
---

# Ordering a meal for delivery with dietary and allergen needs

A parent orders dinner for the family, filters reliably by allergens, and gets food that is safe, on time and as described.

**Outcome** — Every dish shown under an allergen filter has declared allergen data, and at least 80% of orders arrive within the quoted window.

**Agent and system (HAI).** If the product has an AI assistant or agent, build every step marked "Agent and system (HAI)" exactly as recorded — mode, trigger, goal, actions, failure response and handover; no step runs above Advisory — and open the HAI skill (`hai-experience`, Human-Centred Agentic Intelligence) for the full rules. The AI always calls itself an "AI assistant" or "AI agent", never just "agent".

This skill says *what happens and in what order*. It never specifies colour, type or spacing: describe screens as compositions of Celestial core v1.6 components and patterns, and let the active design skill render them.

---

## Persona — Tariq, Parent (36), ordering dinner for a family of four

> “My son has a nut allergy. If you’re not sure, don’t show me the dish.”

Orders on her phone after work; one child has a severe peanut allergy and her partner is vegetarian.

**Goals**
- See only dishes safe for her son
- Order for everyone in one basket
- Know when it will arrive

**Pains**
- “May contain” info missing or hidden
- Allergy notes ignored by the kitchen
- Delivery windows that keep slipping

**Behaviours**
- Reorders from trusted restaurants
- Reads allergen details for every new dish
- Phones the restaurant when unsure

**Access needs**
- Busy and often interrupted — needs the basket to persist
- Sometimes orders by voice while cooking

---

## Domain — Food delivery

- Allergen information for the 14 regulated allergens (UK/EU food information rules) is available before ordering for every dish
- Dishes without complete allergen data are excluded from allergen filters, never assumed safe
- Allergy notes are passed to the restaurant prominently and the customer is told to contact the restaurant for severe allergies
- Alcohol and age-restricted items require age verification at delivery
- Prices, service fees and delivery fees are shown before checkout

Vocabulary to use: `allergen`, `may contain`, `dietary filter`, `delivery window`, `service fee`, `rider / courier`

## Technology — Native mobile app (iOS / Android) and web

Inputs: Touch, Voice assistant, Screen reader

- Allergen data comes from the restaurant menu record, versioned with a last-updated date
- Live courier location updates at least every 30 seconds
- Basket persists across app closes for 24 hours

---

## Journey (6 steps)

| # | Step | Goal | Compose with | Copy |
|---|---|---|---|---|
| 1 | **Set needs** | Save dietary and allergen needs once | `form + chips` | “Hide dishes containing: Peanuts, Tree nuts” |
| 2 | **Browse** | Find restaurants and dishes that meet those needs | `list + filters` | “38 dishes without peanuts or tree nuts at Hill Street Kitchen” |
| 3 | **Dish detail** | Check allergens and customise | `detail` | “Contains: milk, gluten · May contain: sesame” |
| 4 | **Checkout** | Review basket, fees, allergy note and time | `table + totals` | “Total £42.60 · includes £2.99 delivery and £1.50 service fee” |
| 5 | **Track** | Follow preparation and delivery | `progress` | “Being prepared · Arriving 19:10–19:25” |
| 6 | **Delivered** | Confirm delivery and report problems | `feedback` | “Enjoy your meal. Something wrong? Report it in 2 taps.” |

### 1. Set needs

- Needs saved to the profile and applied everywhere
- Explain that unlisted dishes are hidden, not assumed safe
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the first allergen chip; chips are toggle buttons with Space, and voice control can select them by their visible names.
  - Announced (A11Y-S1): Title "Your dietary needs" is read; each chip reads its name and "selected", and saved needs are announced politely.
  - Errors (A11Y-E1): If saving fails, the message in text beside the chips says what to try, and the chosen needs are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Explain that unlisted dishes are hidden, not safe, in one plain sentence, and name each allergen in full.

### 2. Browse

- Active filters shown at the top of every menu
- Count of hidden dishes visible with a reason
- **empty:** No dishes here meet your needs. Try another restaurant.
- **loading:** Menu loading — filters apply before dishes appear
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the active filters at the top, then the dish list; filters are buttons, and each dish is one link that can be opened by voice.
  - Announced (A11Y-S1): Title is the restaurant name; "38 dishes without peanuts or tree nuts" and the hidden count are announced politely when filters apply.
  - Errors (A11Y-E1): An empty list is explained in text with a link to try another restaurant; the person's needs and filters are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Say "dishes without peanuts" in plain words and give the reason each dish is hidden.
- **Agent and system (HAI):**
  - Agent mode: Advisory
  - Trigger / cue: The customer opens the home list or a restaurant menu, or asks the AI assistant for “something like last Friday’s order”.
  - Agent goal: Suggest dishes the family is likely to want that already meet every saved need.
  - Agent actions: Says it is an AI assistant that suggests dishes from past orders, only from dishes that pass the saved filters, and that it cannot judge allergens. Shows up to five suggestions, each with why it matches (ordered before, like a past dish, vegetarian) and the date of the restaurant’s allergen record, marked as suggested by the AI assistant. The customer opens a dish to check it and adds it themselves.
  - Agent tone: Warm, brief and literal about food; no hurry.
  - Agent type: Vertical food-ordering AI assistant; single.
  - Multi-agent handoff: Menu service applies the saved filters first → AI assistant ranks only the dishes that pass.
  - Goal failure response: Data unavailable (allergen data missing for a dish): leave it out and never call it safe. Ambiguous input (“something healthy”): ask what that means for the family. Constraint violation (asked to ignore a filter or suggest a dish without allergen data): refuse, say why and show the restaurant’s phone number. Goal drift (suggests from a closed or out-of-area restaurant): re-align to open restaurants that deliver here. Low confidence on similarity: say so and show the past order instead.
  - Failure handover trigger: The customer asks about an allergy the record doesn’t answer, or asks for a person → customer service immediately, with the handover context package, and the restaurant’s phone number is shown.
  - Data needs: Saved dietary and allergen needs, past orders, menus already filtered by the allergen record with its last-updated date, opening hours and delivery area.
  - Agent memory: Episodic: past orders, used only for suggestions; the customer can view, edit or switch this off. Saved needs are kept exactly as the customer set them and are never changed by the AI assistant.
  - Regulatory classification: Food safety and personal data (allergen needs are health data, used with consent only to filter); consumer protection for prices; minimal AI risk because suggestions never override filters; AI interaction disclosed.

### 3. Dish detail

- Contains and may contain listed separately
- Allergen info shows the date it was last updated
- **error:** Allergen information isn’t available for this dish. Contact the restaurant before ordering.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the dish heading; allergen lists are text with Contains and May contain as separate headings, and extras are native checkboxes before Add.
  - Announced (A11Y-S1): The dish name, then "Contains: milk, gluten" and "May contain: sesame" are read with the last-updated date; added to basket is announced politely.
  - Errors (A11Y-E1): If allergen data is missing, a text message beside the list says to contact the restaurant, and Add is explained, not hidden; selected extras are kept.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Keep Contains and May contain separate, and show the last-updated date in full words.

### 4. Checkout

- Allergy note field pre-filled from saved needs and editable
- All fees itemised before payment
- **error:** One dish changed since you added it. Check the new allergen info.
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the basket heading, then items, the allergy note and fees; the note is a labelled text field pre-filled and editable, and Pay follows a review of the total.
  - Announced (A11Y-S1): The total and each fee are read in order; a changed dish is announced assertively, and the new allergen information is linked from the message.
  - Errors (A11Y-E1): A changed dish is named in text beside the item, linked to its new allergen information, and the basket and allergy note are kept; payment needs a review of items and total.
  - Time limits (A11Y-W1): The basket is kept for 24 hours; a warning appears at least 20 seconds before any payment session ends, with a button to continue.
  - Language (A11Y-L1): Itemise every fee in pounds, such as "2.99 pounds delivery", and say what the allergy note is for.

### 5. Track

- Stages: Accepted, Preparing, On the way, Delivered
- Delays shown with a new window and an option to cancel
- **loading:** Waiting for the restaurant to accept — usually under 3 minutes
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the status heading; the four stages are an ordered list with the current one marked in text, and Cancel is a normal button when offered.
  - Announced (A11Y-S1): Status changes, such as "Being prepared, arriving 7:10 to 7:25 pm", are announced politely; the window update and a delay are read in full, without moving focus.
  - Errors (A11Y-E1): If the restaurant has not accepted, the text says so and the usual wait; cancelling asks for a confirm step and shows what happens to payment.
  - Time limits (A11Y-W1): No time limit. The wait for acceptance is stated, and the person can leave and return.
  - Language (A11Y-L1): Write the arrival window as full times, and name the four stages in the same words each time.

### 6. Delivered

- Report missing items or allergy concerns quickly
- Allergy incidents go to a priority route, not a rating
- **Accessibility:**
  - Keyboard (A11Y-K1): Focus lands on the heading; Report is one clear button, then a short list of problems with allergy concerns first.
  - Announced (A11Y-S1): "Enjoy your meal" is read as the heading; a submitted report is announced politely with its reference.
  - Errors (A11Y-E1): Report errors are written in text beside the field and linked to it; what was typed is kept, and allergy issues are marked as priority in words.
  - Time limits (A11Y-W1): No time limit.
  - Language (A11Y-L1): Use "allergy concern" and "missing item" as plain labels, and say what happens after a report.

---

## Principles

1. Safety over choice: missing allergen data means hidden, not safe
2. Saved needs apply everywhere without re-entering
3. All fees before payment
4. Honest, updated delivery windows
5. A fast route to report allergy incidents

## Do / Don't

**Do**
- Separate “contains” from “may contain”
- Pass allergy notes to the kitchen prominently
- Show the last-updated date of allergen info

**Don't**
- Assume a dish is safe because no allergens are listed
- Hide service fees until the last screen
- Treat an allergy incident as a normal star rating

## Accessibility (core v1.0, WCAG 2.2 AA)

Acceptance criteria — each ID is a requirement in Celestial's accessibility core; test against it before release.

- A11Y-N1: Allergen lists are text, with icons also labelled for screen readers, and Contains and May contain are separate headed lists
- A11Y-T1: Filter chips are at least 44 by 44px and selected state is shown in text and shape
- A11Y-S1: Delivery status updates are announced politely, and no content moves automatically without a pause control
- A11Y-R1: At system text size 200% allergen text is never truncated and no horizontal scrolling is needed
- A11Y-E3: Checkout shows itemised fees, the allergy note and a review of the basket before payment, and cancelling shows the effect on payment
- A11Y-E1: Changed dishes and missing allergen data are named in text beside the item, with the basket kept
- A11Y-W1: The 24-hour basket is kept, and any payment session timeout is warned at least 20 seconds before

Requirements this experience layer owns: **A11Y-V1** Video and audio have captions, transcripts or audio description; nothing plays sound automatically for over 3 seconds; **A11Y-K1** Every action works by keyboard in a logical order, with no keyboard traps; single-key shortcuts can be turned off or remapped; **A11Y-G1** Nothing is drag-, gesture- or motion-only: each has a single tap or click alternative, and actions fire on release so they can be cancelled; **A11Y-N1** Every page has a clear title, headings, landmarks and a skip link, and can be found more than one way; **A11Y-N2** Controls have visible labels and instructions; links say where they go; the accessible name contains the visible label; **A11Y-S1** Status, results and errors are announced to screen readers; **A11Y-E1** Errors are named in text, explained, and keep what the person typed; **A11Y-E2** Never ask for the same information twice in one flow; personal fields declare their purpose so they can be autofilled; **A11Y-E3** Money, legal and data actions can be checked, corrected or undone; **A11Y-A1** Signing in needs no memory or puzzle test; **A11Y-H1** Navigation, help and repeated components stay in the same place with the same names on every step; **A11Y-U1** Focusing or changing a field never moves the person somewhere else or submits without warning; **A11Y-W1** Time limits warn first and can be extended; **A11Y-L1** Plain language; no unexplained jargon or abbreviations.

Every WCAG 2.2 Level A and AA success criterion (55 of 55; 4.1.1 Parsing is obsolete) maps to a core requirement: 1.1.1 Non-text Content (A) → A11Y-I1 · 1.2.1 Audio-only and Video-only (Prerecorded) (A) → A11Y-V1 · 1.2.2 Captions (Prerecorded) (A) → A11Y-V1 · 1.2.3 Audio Description or Media Alternative (Prerecorded) (A) → A11Y-V1 · 1.2.4 Captions (Live) (AA) → A11Y-V1 · 1.2.5 Audio Description (Prerecorded) (AA) → A11Y-V1 · 1.3.1 Info and Relationships (A) → A11Y-P1 · 1.3.2 Meaningful Sequence (A) → A11Y-P1 · 1.3.3 Sensory Characteristics (A) → A11Y-C2 · 1.3.4 Orientation (AA) → A11Y-R1 · 1.3.5 Identify Input Purpose (AA) → A11Y-E2 · 1.4.1 Use of Color (A) → A11Y-C2 · 1.4.2 Audio Control (A) → A11Y-V1 · 1.4.3 Contrast (Minimum) (AA) → A11Y-C1 · 1.4.4 Resize Text (AA) → A11Y-R1 · 1.4.5 Images of Text (AA) → A11Y-I1 · 1.4.10 Reflow (AA) → A11Y-R1 · 1.4.11 Non-text Contrast (AA) → A11Y-C1 · 1.4.12 Text Spacing (AA) → A11Y-R1 · 1.4.13 Content on Hover or Focus (AA) → A11Y-O1 · 2.1.1 Keyboard (A) → A11Y-K1 · 2.1.2 No Keyboard Trap (A) → A11Y-K1 · 2.1.4 Character Key Shortcuts (A) → A11Y-K1 · 2.2.1 Timing Adjustable (A) → A11Y-W1 · 2.2.2 Pause, Stop, Hide (A) → A11Y-M1 · 2.3.1 Three Flashes or Below Threshold (A) → A11Y-M1 · 2.4.1 Bypass Blocks (A) → A11Y-N1 · 2.4.2 Page Titled (A) → A11Y-N1 · 2.4.3 Focus Order (A) → A11Y-K1 · 2.4.4 Link Purpose (In Context) (A) → A11Y-N2 · 2.4.5 Multiple Ways (AA) → A11Y-N1 · 2.4.6 Headings and Labels (AA) → A11Y-N1 · 2.4.7 Focus Visible (AA) → A11Y-F1 · 2.4.11 Focus Not Obscured (Minimum) (AA) → A11Y-F1 · 2.5.1 Pointer Gestures (A) → A11Y-G1 · 2.5.2 Pointer Cancellation (A) → A11Y-G1 · 2.5.3 Label in Name (A) → A11Y-N2 · 2.5.4 Motion Actuation (A) → A11Y-G1 · 2.5.7 Dragging Movements (AA) → A11Y-G1 · 2.5.8 Target Size (Minimum) (AA) → A11Y-T1 · 3.1.1 Language of Page (A) → A11Y-L2 · 3.1.2 Language of Parts (AA) → A11Y-L2 · 3.2.1 On Focus (A) → A11Y-U1 · 3.2.2 On Input (A) → A11Y-U1 · 3.2.3 Consistent Navigation (AA) → A11Y-H1 · 3.2.4 Consistent Identification (AA) → A11Y-H1 · 3.2.6 Consistent Help (A) → A11Y-H1 · 3.3.1 Error Identification (A) → A11Y-E1 · 3.3.2 Labels or Instructions (A) → A11Y-N2 · 3.3.3 Error Suggestion (AA) → A11Y-E1 · 3.3.4 Error Prevention (Legal, Financial, Data) (AA) → A11Y-E3 · 3.3.7 Redundant Entry (A) → A11Y-E2 · 3.3.8 Accessible Authentication (Minimum) (AA) → A11Y-A1 · 4.1.2 Name, Role, Value (A) → A11Y-P1 · 4.1.3 Status Messages (AA) → A11Y-S1.

Core minimums always apply: 4.5:1 text, 3:1 UI and focus, visible focus on every control, 44px touch targets, no meaning by colour alone, reduced motion respected.

## Content and voice

- Allergen copy is literal: “Contains: peanuts” never “Nutty goodness”
- Safety prompt is clear and calm: “For severe allergies, call the restaurant before ordering.”
- Delay copy gives a new window: “Running 10 minutes late — now 19:20–19:35.”

## Agent and system (HAI)

Acceptance criteria from the HAI skill (`hai-experience`):

- The AI assistant says it is AI and suggests only dishes that already pass every saved allergen and dietary filter with complete allergen data; a suggestion never overrides or loosens a filter
- The AI assistant never states, guesses or infers allergens from dish names, photos or descriptions; allergen facts come only from the restaurant’s menu record with its last-updated date
- Each suggestion says why it matches (a past order, a saved need) and is marked as from the AI assistant; nothing goes into the basket until the customer adds it, and a pricier dish or extra is never suggested without saying so
- The customer sees every dish, each fee, the allergy note and the total before paying, pays and does any bank check themselves, and the confirmation says how to cancel and get a refund
- An allergy concern, a payment problem or a request for a person goes to a person immediately with the handover context package, and the restaurant’s phone number is shown

## Edge cases

- Restaurant updates a recipe after the order — notify the customer and allow cancellation
- Substitution offered by the restaurant — require the customer to accept it, with allergen info
- Courier cannot find the address — call or text options plus a map pin
- Age-restricted item and no ID at the door — item returned, refund issued, explained in advance
- Customer reports an allergic reaction — show emergency guidance first, then the incident form

## Building it into a product

What this journey needs from any product that uses it — generic, with no supplier names. The Product spec skill (`product-spec-experience`) merges these across journeys into one PRODUCT.md.

### Data it needs (conceptual)

- Customer — name, email, phone, delivery addresses · relates to Dietary profile, Order, Basket · personal data
- Dietary profile — allergens to hide, diets, consent to use for filtering, last changed · relates to Customer · personal data
- Restaurant — name, opening hours, delivery area, phone · relates to Dish, Order
- Dish — name, price, contains, may contain, allergen data complete, allergen record last updated, version · relates to Restaurant, Basket
- Basket — dishes, customisations, added by (customer only), subtotal, delivery fee, service fee, total, expires at · relates to Customer, Order · personal data
- Order — order number, dishes and versions, allergy note, fees, total, delivery window, status, age-restricted items, cancel and refund terms · relates to Customer, Restaurant, Payment, Delivery · personal data
- Payment — amount, method type, payment token, authentication outcome, status, refunds · relates to Order · personal data
- Delivery — stage, courier location, window, delay reason, age check outcome · relates to Order · personal data
- Incident report — type, allergic reaction, description, priority, status, outcome · relates to Order · personal data
- AI assistant suggestion — dish, reason shown, allergen record date, opened, added by customer, time · relates to Customer, Dish · personal data

### Systems it touches

- Menu and allergen data service — reads menus, allergen records, last-updated dates · when down: Menus are not shown under allergen filters rather than shown unfiltered; the customer is told why.
- Order service — reads basket, order status; writes orders, allergy notes · when down: Ordering pauses before payment and the basket is kept for 24 hours.
- Restaurant order system — reads orders, allergy notes; writes accepted, prepared, substitution offers, recipe changes · when down: No order is taken for that restaurant; the customer is told before paying.
- Payment provider — reads authentication outcome, payment status; writes payment token, charge, refund · when down: Pay is unavailable, no charge is made and the basket is kept.
- Courier dispatch and location — reads courier position, route; writes stage, delivery window, delivered · when down: Show the last known stage and window with its time.
- Notification service; writes order updates, delay notices, recipe change notices · when down: Updates show in the app; messages are retried.
- Customer service and incident route — reads orders, incident reports; writes refunds, incident outcomes · when down: Emergency guidance and the restaurant’s phone number are still shown; reports are queued as priority.
- AI assistant service — reads filtered menus, past orders; writes suggestions marked as made by the AI assistant · when down: Browsing and filters work unchanged; suggestions are simply not shown.

### Roles

- Customer — set and change dietary and allergen needs, browse and add dishes, edit the allergy note, pay and authenticate, cancel when allowed, accept or refuse substitutions, report a problem or allergy incident, ask for a person
- Restaurant staff — keep allergen records current, accept orders, see allergy notes prominently, offer substitutions with allergen info
- Courier — deliver and update the stage, check age ID for restricted items, contact the customer about the address
- Customer service — handle allergy incidents as priority, cancel and refund, contact the restaurant
- AI assistant — suggest dishes that pass saved filters, with reasons, show the allergen record date, show how to reach a person, works at most in Advisory mode

### Default targets (the product confirms or replaces them)

- Allergen data coverage under filters: 100% (range 100%; no lower target)
- On-time delivery within the quoted window: at least 80% (range 75–90%)
- Order completion (basket started to order placed): at least 70% (range 60–80%)
- Allergy incidents caused by data errors: 0 (range 0)
- Basket kept across app closes: 24 hours (range 24–72 hours)
- Courier location update: every 30 seconds (range 10–30 seconds)
- Restaurant acceptance: under 3 minutes (range 2–5 minutes)
- Order, payment and incident records: the legal minimum for the jurisdiction (range set by tax, consumer and food safety law)

### Required inputs and configuration

- Restaurant menu records covering the 14 regulated allergens, with last-updated dates
- Delivery areas, delivery fees and service fee rules
- Age-restricted item rules and age checks at the door
- Cancellation, substitution and refund policy
- Allergy incident route and emergency guidance, reviewed for food safety
- Payment provider with bank authentication
- Customer service contact route and hours

---

## Measures

| Measure | Target | How |
|---|---|---|
| Allergen data coverage | 100% | Dishes in allergen-filtered results with complete data |
| On-time delivery | ≥ 80% | Orders delivered within the quoted window |
| Allergy incidents | 0 caused by data errors | Incident reports traced to wrong or missing data |
| Order completion | ≥ 70% | Basket started → order placed |

Research: Interviews and ordering tests with parents of children with severe allergies; Audit of restaurant allergen data completeness and freshness; Food safety review of allergen copy and incident routing.

---

When building this journey: follow the steps in order, compose each screen from core components and patterns only, keep the persona's access needs and the domain rules non-negotiable, and take every visual value from the active design skill.

## Using this journey in other outputs
- **Deck or readout**: one slide for the persona (name, role, quote, goals, pains), one per step (goal, screen, the principle that matters most, its error state), then measures with targets. 16:9.
- **Spec or document**: a section per step with goal, screen composition, copy, states and acceptance criteria; principles and accessibility rules as a checklist at the end.
- **Look and feel**: this skill is brand-agnostic. If a design skill is named or installed (e.g. "in Mars"), take every colour, font and shape from it; otherwise use plain neutral styling and say which design skill would apply.
