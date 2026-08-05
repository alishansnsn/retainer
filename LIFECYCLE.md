# LIFECYCLE

Eleven stages. A practice moves through them in order the first time and then loops through 02 to 08 forever.

Each stage has an exit test. A stage is done when the test passes, not when you feel finished.

Forty-eight skills across eleven stages are built. Every stage in the map has skills behind it. Individual skills still on the roadmap are named inside their own stage and honestly marked as such, and nothing pretends to exist that does not. There are 47,000-odd public agent skills in the wild and they average about half marks on quality. Forty-eight that work beat a hundred that describe themselves.

## Map

| Stage | Name | Skills | Status |
| --- | --- | --- | --- |
| 00 | Setup | `init` | built |
| 01 | Position | `value-audit` | built, partial |
| 02 | Find | `icp-define`, `icp-find`, `enrich`, `signal-watch` | built |
| 03 | Reach | `outreach`, `follow-up`, `referral-ask`, `linkedin-engine` | built |
| 04 | Convert | `screen`, `discovery-prep`, `discovery-debrief`, `proposal`, `objections`, `close-plan` | built |
| 05 | Onboard | `intake`, `contract`, `welcome`, `expectations`, `kickoff`, `baseline` | built |
| 06 | Deliver | `session-prep`, `session-note`, `between`, `deliverable` | built |
| 07 | Prove | `measure`, `attribute`, `case`, `participation` | built |
| 08 | Keep | `risk`, `renew`, `expand`, `end` | built |
| 09 | Run | `next`, `progress`, `invoice`, `chase`, `capacity`, `revenue`, `forecast`, `time-audit` | built |
| 10 | Evolve | `ledger-save`, `ledger-replay`, `antenna-watch`, `antenna-digest`, `quarter-close` | built |

Stages 03, 04, 05 and 08 are chains. Each skill consumes what the previous one recorded in `.state/engagements.md` and writes its own state so the next one can read it. `screen` is the stop valve: a decline there ends the row and nothing downstream runs. Stage 08 chains the same way with one difference: `risk` runs monthly on its own schedule and gates `renew`, `expand` and `end` rather than preceding them in order. The keys are documented in `.state/engagements.md`.

The chain crosses from prospect to client between `contract` and `welcome`, and that is the only transition in the map that changes what the rest of the system does with a row. It is documented once, in `.state/engagements.md`, rather than in each skill that touches it.

---

## 00 Setup - built

Get ground truth on disk.

You answer questions about your practice and `PRACTICE.md` gets written. Then `.state/engagements.md` and `.state/quarter.md` get seeded with what you already have.

**Skill:** `init`

**Exit test:** `awk '/^## 1\. Identity/{f=1} /^## 11\./{f=0} f' PRACTICE.md | grep -c '\[\[FILL:'` returns 0 or every remaining marker is deliberately `UNKNOWN`. The slice matters: the placeholder convention near the top of the file quotes the marker to explain it, and section 11 is a worked example, so an unscoped `grep` over the whole file never returns 0 even on a finished file.

## 01 Position - built, partial

Work out what you are actually selling and what unit you are being priced on.

`value-audit` is the diagnostic. It counts how much of your value is invisible to your clients, identifies the unit you are priced on, and checks whether you are over-delivering. The reasoning behind it is in `playbooks/metered.md`.

**Skill:** `value-audit`

**Exit test:** you can state your result as a change with a direction and a size, and section 4 of `PRACTICE.md` says so in words a client would use.

**Roadmap for this stage:** `offer-design` (turn a result into a scoped offer with a baseline), `rate-set` (price from the client's cost of inaction rather than your calendar), `refuse` (write the anti-ICP that survives a slow month).

## 02 Find - built

Decide who you serve, build a real list of them, find the right person, and watch for the moment they become reachable.

Four skills, run in this order:

1. `icp-define` - who you serve and who you refuse, derived from your own client history
2. `icp-find` - a described market becomes a list of named organisations
3. `enrich` - the right role at each one, plus a route in
4. `signal-watch` - trigger events that make a prospect worth contacting this week

`icp-find` and `enrich` can use OpenOutreach. `signal-watch` can use Agent-Reach. Both are optional. See `INTEGRATIONS.md`.

**Exit test:** `.state/engagements.md` holds at least 20 rows of type `prospect`, each with a named buyer role, and at least 5 carry a signal dated inside the last 30 days.

## 03 Reach - built

Make contact, built from what is happening to them, and keep contact without becoming a nuisance.

Four skills, and three routes into a conversation.

1. `outreach` - the first message, built from the prospect's signal. Your offer appears late or not at all.
2. `follow-up` - touches 2, 3 and 4. The angle changes every time, and at four the row is dead and that gets written down.
3. `referral-ask` - the highest-yield channel in the map. Who to ask, when in the engagement, and the difference between asking for a name and asking for an introduction.
4. `linkedin-engine` - comment, connect, convert, sixty minutes a week, so that first contact is never actually first.

Drafts go to `drafts/` and you approve them. Nothing sends itself, ever. `linkedin-engine` needs a platform login and therefore a burner account. See `INTEGRATIONS.md`.

**Exit test:** every prospect with a fresh signal has a drafted message or a written reason for skipping, every sent message has a `sequence:` line, and no sequence has run past four touches.

## 04 Convert - built

Turn a conversation into a signed engagement.

This is where the pricing unit is either won or lost. Priced on the hour here and you carry the hour for the whole engagement.

Six skills, run in this order, each one reading what the last one wrote:

1. `screen` - fit and nightmare-client scoring before a discovery slot is spent. **This is the stop valve.** A decline here ends the row and nothing below runs.
2. `discovery-prep` - a one-page brief from public signal and prior state, with the nine questions and the two written hypotheses.
3. `discovery-debrief` - within two hours of the call. Scope, budget, decision process, and the real problem underneath the stated one.
4. `proposal` - three options that differ in result, priced against their cost of inaction, capped at the evidence rung `value-audit` says the practice can defend.
5. `objections` - their likely five, derived from their own debrief rather than a generic list, with the evidence each answer needs.
6. `close-plan` - who signs, what unblocks them, by when. Sent to them to correct, which is what turns it from a forecast into a qualification.

`proposal` is the skill that connects positioning to money. It reads `value-audit` output and sections 4, 5 and 8 of `PRACTICE.md`, and it will not quote above the rung the evidence supports. The reasoning is in `playbooks/metered.md`.

**Exit test:** a signed agreement that names a result and a baseline, and does not name an hourly rate. Plus every stage `04` row either carries a `close_plan:` key with a kill date, or is `declined` with a reason.

## 05 Onboard - built

Record the baseline in week one.

The most valuable stage in the whole map and the one most practices skip. No baseline means no distance travelled, which means no evidence, which means the next negotiation is about the hour again. Everything else in this stage exists to make the baseline happen on time, with the right person in the room and the data access already granted.

Six skills, run in this order:

1. `intake` - one structured pass that captures everything the rest of the engagement needs, so nothing gets asked twice. Every field names the skill that consumes it.
2. `contract` - scope copied verbatim from the proposal, the explicitly-out list, change requests priced as results rather than hours, payment timing, and what happens if the client goes quiet. Out for signature through Documenso or by hand.
3. `welcome` - the first 72 hours, on two emails and one page, scheduled in advance so none of it needs the practitioner. This is where most practices over-deliver and set a precedent they carry for a year.
4. `expectations` - access, responsiveness, decision authority and homework, with a number on every commitment, and the clause that says what happens when they do not reply.
5. `kickoff` - session one, ninety minutes, forty of them on the baseline with the data owner in the room.
6. `baseline` - the before state, three measures, six definition parts each, dated, confirmed by the client, with the attribution position decided before there is a result to defend.

`intake` and `contract` run while the row is still a prospect, because a contract has to exist before there is a signature. The row becomes a client on countersignature and `welcome` is the first thing that runs after it.

This stage creates the per-client record at `clients/<id>/`. The convention is in `clients/README.md` and the one file a later stage parses is `clients/<id>/ledger.md`, whose format is fixed in `skills/baseline/SKILL.md`.

**Exit test:** every `type: client` row has a `baseline:` key pointing at a `clients/<id>/ledger.md` with three measures, six definition parts on each, an `as_of` date, and a recorded confirmation or an honest `confirmed: no`. Section 7 of `PRACTICE.md` says `yes` rather than `no` or `partial`.

**Roadmap for this stage:** `change-note` (raise, price and file a change request without reopening the contract), `pause` (invoke the quiet clause and restart cleanly).

## 06 Deliver - built

Do the work, at low load for the client.

`kickoff` has already created `clients/<id>/sessions/` and written the first note into it, so this stage appends rather than inventing anything.

Four skills. The first three run on a rhythm and the fourth is rare.

1. `session-prep` - fifteen minutes of recall before a session, on one page, readable in three. It writes no file, because everything on it already exists in the session notes and a second copy would drift.
2. `session-note` - one page after every session, decisions separated from discussion, a named owner and a real date on every action. It works from a transcript, from typed notes, or from the practitioner talking it through, and it assumes no recording tool.
3. `between` - the async layer, on one conditional nudge and one unconditional month note, capped at two messages a month. `ETHOS.md` principle 3 governs it.
4. `deliverable` - a branded client document through the typst template in `brand/`. Most things in this stage are not documents and the skill's first table says which.

Every note carries every open action, so the newest session note is the complete open list. `session-prep` depends on that property and it is why it reads one file rather than eight.

Client verbatim is marked in a fixed two-line shape so stage 07 can lift it. The shape is in `skills/session-note/SKILL.md`.

**Exit test:** the client can say what changed this month without opening a document, and every session in `clients/<id>/sessions/` has a note with at least one named owner and date on it.

**Roadmap for this stage:** `escalate` (raise a drifting engagement before it reaches renewal).

## 07 Prove - built

Turn the work into evidence.

Re-cut the baseline measures on the same definitions. Get the client's own finance or ops function to sign the number. Write it into section 8 of `PRACTICE.md`.

**This stage is only possible because stage 05 exists.** Everything it needs is already on disk in `clients/<id>/ledger.md`: the three measures, the six definition parts on each, the `as_of` date, who confirmed it, and the attribution position written before there was a result to defend. The `## Re-cuts` table in that file is left empty by `baseline` for this stage to append to, one row per measure per re-cut. Stage 06 leaves the other half. Client verbatim is marked in a fixed shape in every session note and `case` lifts it from there without a second conversation.

Four skills, run in this order:

1. `measure` - re-cut the baseline on identical definitions, and get the client's own finance or operations function to sign the number
2. `attribute` - what would have happened anyway, from the counterfactual, confounders and claim ceiling recorded in week one
3. `case` - the one-page evidence note, internal named and external anonymised, with an explicit consent gate between them
4. `participation` - whether the client is actually showing up, scored and banded, read alongside the re-cut and passed to stage 08

`participation` runs during delivery rather than at the end, and is listed fourth because it is read by the other three rather than ordered after them.

This is where the ladder moves. Baseline at kickoff, re-cut here, a higher rung in `value-audit`, a higher fee on the next `proposal`, and `proposal` enforces the cap. Nothing else in the map raises what the practice can charge.

`case` is the only writer of section 8 of `PRACTICE.md`, and stage 08 hands it a candidate row rather than writing one. The rule is in `PRACTICE.md`.

**Exit test:** every active client has at least one dated, sourced claim in section 8.

## 08 Keep - built

Renew, expand, or end cleanly.

`kickoff` recorded the buyer's own answer to "what would make you say this was not worth it" in the `renewal_risk` key, verbatim, in week one. That is the renewal objection in their words from before anything went wrong, and it is the first thing to read here.

Four skills. `risk` runs monthly on every live client and gates the other three. `renew` opens the next term from the re-cut. `expand` decides whether a second engagement is real. `end` closes cleanly and hands the client to `referral-ask` as an advocate.

`risk` and `participation` overlap on purpose and answer different questions. `participation` asks whether the client is doing the work. `risk` asks whether the client is leaving. Three of the ten inputs are shared, and where `clients/<id>/participation.md` exists `risk` inverts its readings rather than counting its own.

**Exit test:** no renewal conversation happens without the evidence pack in the room, every live client has a `risk:` line dated inside the last month, and every `type: past` row carries an `ended:` key and an `advocate:` decision.

## 09 Run - built

Know what to do next, see the whole board, and get paid for what has already been sold.

Two halves, and they answer different questions. The manager half answers what to do now and what the position is. The money half answers whether the practice can pay for itself, how much more it can hold, and what happens when a client does not pay.

**The manager half.** `next` reads `.state/` and returns one action. Not a list, not a dashboard, one action. `progress` shows every client and prospect and their stage on one screen.

**The money half.** `invoice` raises a payment on the timing the contract already fixed and attaches one page of evidence to it, because an invoice that arrives with the month's result attached gets queried less than one that arrives alone. `chase` runs a five-rung ladder on an unpaid invoice, from a soft nudge to the contract's suspension clause, and rung 4 is the day work stops. `capacity` says how many clients this practice can actually hold, and shows the case where taking one more reduces total income by degrading delivery on the others. `revenue` reports booked, delivered and collected as three separate numbers, with the definitions and both gaps made visible. `forecast` projects next quarter from carry-in, renewals and the weighted pipeline, as a range with its own error bars rather than a confident point. `time-audit` ranks the administrative load by hours consumed and automation return, and excludes the relationship work by design.

The money half is downstream of stage 05 and sets nothing itself. Payment timing, the suspension date and the quiet clause were all decided by `contract` and live in the `## Terms` block of `clients/<id>/brief.md`. The fee was decided at stage 04 and lives in `signed:`. Nothing in this stage reopens either. What it adds is that the agreed thing actually happens, on the dates it was agreed for.

State lives in files, so a session that starts cold can pick up exactly where the last one stopped. Engagements are projects, quarters are milestones, stages are phases.

**Skills:** `next`, `progress`, `invoice`, `chase`, `capacity`, `revenue`, `forecast`, `time-audit`

`invoice` can use Invoice Ninja, drafts only. Optional. See `INTEGRATIONS.md`.

**Exit test:** open a fresh session with no history, run `next`, and get a correct answer. Plus every invoice raised carries a state on its `invoice:` line, no invoice has passed the contract's suspension date without either a payment or a `suspended:` key, and `capacity` and section 10 of `PRACTICE.md` agree on the number of open slots.

**Roadmap for this stage:** `outgoings` (the practice's own costs against the collected figure), `reserve` (how many months of floor revenue the practice survives with no new work).

## 10 Evolve - built

Get better at running the practice.

Two things live here, and five skills across them.

**Ledger.** When a run works, save the executable steps rather than a prose summary. The next run replays them instead of rediscovering the method. Measured reductions in orchestration cost on reuse run as high as 57 per cent. `ledger-save` writes the entry, `ledger-replay` runs it against a new input and stops at any step it cannot complete rather than improvising past it. The format is in `ledger/README.md` and both skills implement the manual procedure written there.

**Antenna.** Watches the market on your behalf. Sector news, buyer moves, rate movement, competitor positioning, and what your ICP is complaining about in public. Feeds stages 01 and 02. `antenna-watch` records only what clears the relevance bar into `antenna/feed.md`, one append-only block per record. `antenna-digest` ranks a period by what would actually change a decision and writes at most three findings. It is the part with the highest chance of producing confident noise, and noise is worse than nothing, so both skills are willing to report that nothing happened.

**The quarter.** `quarter-close` reads the quarter against what actually got run, names the skills that fired and the skills that did not, and writes proposals with an `Approve? yes / no` line. Nothing reads that block back. A proposal is applied because a human said yes to that specific proposal, or not at all.

**Skills:** `ledger-save`, `ledger-replay`, `antenna-watch`, `antenna-digest`, `quarter-close`

`antenna-watch` can use Agent-Reach. Optional, and the seven manual sources in the skill are the default path. See `INTEGRATIONS.md`.

**Exit test:** the last quarter close names at least one skill that fired and at least one that did not, every ledger entry has been replayed or is under a quarter old, and the last antenna digest either produced a finding that changed a decision or said plainly that nothing did.
