# RETAINER

Coaches/consultants companion.

RETAINER is an operating system for a solo consulting or coaching practice. It is a set of agent skills plus four plain-text files that hold the truth about your practice. No app, no database, no login. Your practice lives in files you can read.

It exists because of one problem. Clients price you by the hour because the hour is the only unit of your value they can see. RETAINER makes the rest of it visible.

---

## For AI agents

Read these rules before doing anything in this repo. Follow them in order.

- Ground truth lives in `PRACTICE.md`. Never assume facts about the practice that are not written there.
- Read a **slice** of `PRACTICE.md`, never the whole file. Only the Managing Partner agent (`agents/managing-partner.md`) loads it whole.
- Slice command: `awk '/^## 4\./{f=1} /^## 5\./{f=0} f' PRACTICE.md` reads section 4 only. Change the two numbers to read any section.
- Section 11 of `PRACTICE.md` is a worked example for a fictional practice. Never treat it as user data. Never route it to a skill.
- Practice state lives in `.state/engagements.md` (one row per client and prospect) and `.state/quarter.md` (the current goal). The column format is documented at the top of each file. Parse it, do not reinvent it.
- After any skill changes the pipeline, update the matching row in `.state/engagements.md` in the same run. State that is not written down did not happen.
- Per-client material that does not fit a pipeline column or a notes key lives in `clients/<id>/`. The convention is in `clients/README.md`. Nothing is created there before a countersignature.
- If `PRACTICE.md` still contains `[[FILL:` markers inside sections 1 to 10, stop and run the `init` skill first. Count them with `awk '/^## 1\. Identity/{f=1} /^## 11\./{f=0} f' PRACTICE.md | grep -c '\[\[FILL:'`. Never grep the whole file: the placeholder convention quotes the marker to explain it and section 11 is a worked example, so an unscoped count is never 0.
- Never send an email, message, or connection request. Draft it, write it to `drafts/`, and hand it to the user for approval.
- Never read, copy, echo or reference the contents of an integration's credentials file. RETAINER reads credentials from nowhere. It calls a CLI and reads what the CLI prints. See `INTEGRATIONS.md`.
- A row with `type: declined` is out of the pipeline. Do not run a skill on it, and do not reopen it without a new signal with a date on it.
- Never invent a client name, a number, a testimonial, or a result. If a fact is missing, ask or mark it `UNKNOWN`.
- Never overwrite `PRACTICE.md` wholesale. Edit the one section you were asked to change.
- Prefer the recoverable action. If a step is hard to undo, stop and ask.
- Operating principles are in `ETHOS.md`. When two instructions conflict, `ETHOS.md` wins.
- Read `LIFECYCLE.md` to see which stage a request belongs to and which skill covers it. Every stage 00 to 10 is built. A handful of named skills inside those stages are still on the roadmap, and you do not fake one that is.
- Section 8 of `PRACTICE.md` has exactly one writer, the Evidence Officer, through the `case` skill. Everything else that produces a claim hands it over as a candidate row. The rule is in `PRACTICE.md`.

---

## For humans

### What it does

Forty-eight skills across eleven stages, ten agents, and twenty playbooks. Each skill does a single job in the life of a practice, and stages 03, 04, 05 and 08 form chains where each skill reads what the last one wrote.

The stages are the eleven in `LIFECYCLE.md`. Every one of them is built.

**00 Setup**

| Skill | What it does |
| --- | --- |
| `init` | Interviews you and writes your `PRACTICE.md`. Start here. |

**01 Position**

| Skill | What it does |
| --- | --- |
| `value-audit` | Works out how much of your value your clients cannot see, and what unit they are pricing you on. |

**02 Find**

| Skill | What it does |
| --- | --- |
| `icp-define` | Names who you serve and who you refuse. |
| `icp-find` | Turns a described market into a real list of named prospects. |
| `enrich` | Finds the right person at each prospect and a route to reach them. |
| `signal-watch` | Watches for trigger events that make a prospect reachable this week. |

**03 Reach**

| Skill | What it does |
| --- | --- |
| `outreach` | Drafts a first message built from the prospect's situation, not your offer. |
| `follow-up` | Sequences touches 2 to 4, changes the angle each time, and stops at four. |
| `referral-ask` | Decides who to ask, when, and whether to ask for a name or an introduction. |
| `linkedin-engine` | Comment, connect, convert, on a rhythm, so first contact is never cold. |

**04 Convert**

| Skill | What it does |
| --- | --- |
| `screen` | Scores fit and nightmare-client tells before you spend a discovery slot. |
| `discovery-prep` | A one-page brief before the call, with the nine questions and two hypotheses. |
| `discovery-debrief` | Call notes to scope, budget, decision process, and the real problem underneath. |
| `proposal` | Three options priced against their cost of inaction, capped at the evidence you can defend. |
| `objections` | Their likely five, derived from their own situation, answered before they say them. |
| `close-plan` | Who signs, what unblocks them, by when, sent to them to correct. |

**05 Onboard**

| Skill | What it does |
| --- | --- |
| `intake` | One structured pass that captures what every later stage needs, so nothing is asked twice. |
| `contract` | Scope, the explicitly-out list, priced change requests, payment timing, and out for signature. |
| `welcome` | The first 72 hours on two emails and one page, scheduled so none of it needs you. |
| `expectations` | What the client owes you on access, replies, decisions and homework, with numbers on it. |
| `kickoff` | Session one, ninety minutes, forty of them capturing the baseline in the room. |
| `baseline` | Where the engagement starts, defined precisely, dated, and confirmed by the client. |

**06 Deliver**

| Skill | What it does |
| --- | --- |
| `session-prep` | Fifteen minutes of recall before a session, on one page you can read in three minutes. |
| `session-note` | One page after every session. Decisions apart from discussion, an owner and a date on every action. |
| `between` | The async layer, on one nudge and one month note. Two messages a month and no shared channel. |
| `deliverable` | A branded client document through the typst template in `brand/`, when a document is genuinely the answer. |

**07 Prove**

| Skill | What it does |
| --- | --- |
| `measure` | Re-cuts the baseline on identical definitions and gets the client's own finance function to sign the number. |
| `attribute` | Answers what would have happened anyway, and produces a split their sceptic can be shown. |
| `case` | The one-page evidence note, named for you and anonymised for everyone else, with a consent gate between. |
| `participation` | Whether the client is actually turning up, scored on four dimensions and banded. |

**08 Keep**

| Skill | What it does |
| --- | --- |
| `risk` | Six drift signals scored monthly, banded, with the intervention the band calls for. |
| `renew` | Opens the next term from the re-cut and the attributed result rather than from the calendar. |
| `expand` | Tells a second engagement apart from scope creep in a growth costume, and gates it on the first result. |
| `end` | Closes so the client keeps the method, you keep the provable result, and the relationship becomes an advocate. |

**09 Run**

| Skill | What it does |
| --- | --- |
| `next` | Tells you the single next action across the whole practice. |
| `progress` | Shows every client and prospect and their stage on one screen. |
| `invoice` | Raises the invoice on the contract's timing and attaches the month's result to it. |
| `chase` | Five rungs from a soft nudge to the day work stops, with the wording and the dates fixed in advance. |
| `capacity` | How many clients you can actually hold, and what one more would cost the others. |
| `revenue` | Booked, delivered and collected, as three numbers with both gaps named. |
| `forecast` | Next quarter as a range with its error bars, not a confident number. |
| `time-audit` | Ranks the admin by hours saved and payback, and leaves the relationship work alone. |

**10 Evolve**

| Skill | What it does |
| --- | --- |
| `ledger-save` | Saves a run that worked as replayable steps, and refuses anything that is not re-runnable. |
| `ledger-replay` | Runs a saved method against a new case, repairs the steps that no longer hold, and verifies the result. |
| `antenna-watch` | Watches the market against your ICP and records only what clears a stated relevance bar. |
| `antenna-digest` | One page, at most three findings, ranked by what would change a decision. Says so when nothing does. |
| `quarter-close` | Closes the quarter against what actually happened on disk, and proposes changes without applying any. |

### How to install it

Add the marketplace, then install:

```
/plugin marketplace add alishansnsn/retainer
/plugin install retainer@pylondev
```

That installs all 48 skills and 10 agents, namespaced so they do not collide
with anything else you have. Run `/plugin marketplace update` to pull changes.

Then scaffold your practice into whatever directory you want to work from:

```
git clone https://github.com/alishansnsn/retainer /tmp/retainer-src
cp -R /tmp/retainer-src/{PRACTICE.md,ETHOS.md,playbooks,brand,.state,clients,ledger} .
```

Run `init` from that directory. It interviews you and fills in PRACTICE.md.

Prefer to install by hand? Copy `skills/` into `~/.claude/skills/` and `agents/`
into `~/.claude/agents/`, then do the scaffold step above.

`init` will ask you about twenty questions and write your `PRACTICE.md`. Budget thirty minutes. Answer honestly, including the numbers. The rest of the system is only as good as that file.

### How to use it day to day

Run `next` when you sit down. It gives you one action, not a menu. Do the action. Run `next` again.

Run `progress` on a Monday to see the whole board.

Run `value-audit` once a quarter. It is the diagnostic the whole product is built around. Read `playbooks/metered.md` before or after it. `proposal` reads its output and will not quote a fee above the evidence rung it reports, so the two are connected on purpose.

When someone replies, the order is fixed: `screen`, then `discovery-prep`, then `discovery-debrief`, then `proposal`, then `objections`, then `close-plan`. `screen` is allowed to end it, and when it does, nothing after it runs.

When they say yes, the order is also fixed: `intake`, `contract`, then the signature, then `welcome`, `expectations`, `kickoff`, `baseline`. `baseline` is the one that matters and the other five exist to make it happen on time. It writes to `clients/<id>/ledger.md` and that file is what makes stage 07 possible at all.

Through delivery, `session-prep` before each session and `session-note` after it, `between` for the async gap, and `deliverable` on the rare occasion a document is genuinely the answer. Every note carries the full open-action list, which is why `session-prep` reads one file rather than eight.

Months later, the order is `measure`, then `attribute`, then `case`. `measure` re-cuts the baseline and gets it signed, `attribute` decides what is honestly yours, and `case` writes the page that moves you up a rung. Run `participation` monthly in between, because a client who stops turning up produces no evidence, and that costs the next three proposals rather than this one.

Run `risk` monthly on every live client. It gates `renew`, `expand` and `end`, none of which is a conversation you want to open on an account that has been drifting for two quarters unseen.

When they are meant to pay, the order is `invoice`, then `chase` if they do not. Run `revenue` at a month end and `forecast` at a quarter boundary. Run `capacity` before saying yes to anything, because the answer to "can I take this one" should not be decided by how the fee sounds on the day.

At a quarter boundary, run `quarter-close`. It reads what actually happened on disk rather than what you remember, and it proposes rather than applies.

### The four layers

**PRACTICE.md** is ground truth. ICP, offer, rates, delivery model, clients, proof. Every skill reads a routed slice of it and nothing else. This is on purpose. Agent quality drops off once the relevant context passes roughly fifty thousand tokens, even on models with million-token windows. Context gets routed, not broadcast.

**The Firm** is ten agents in `agents/`. The Managing Partner holds full context and coordinates. The other nine are isolated, each with its own objective, output format and tool list, none of it inherited.

The Closer is the only one that ever sees your rate card, and it is the only one that does not see who your clients are. The Chief of Staff owns the client record and gets one line of the rate card, the payment terms, and nothing else from it. The Delivery Lead reads no part of `PRACTICE.md` at all, because a session note shaped by the offer is a session note that argues for the offer. The Evidence Officer owns the ledger, the re-cuts and the case note, and it is the only thing in the system that writes a claim into section 8. The Retention Analyst reads more of one client's history than any other agent and writes nothing, because an agent that both scores an account and writes the document that saves it will find a score that justifies the document. Finance owns invoices, chasing, capacity and forecasting, and never opens section 5. The Field Watcher owns the market watch and the ledger of replayable methods, reads the ICP slice, and never sees the rate card. The Researcher and the Rainmaker sit at the front of the pipeline, on facts and on first messages.

Ten is a ceiling, not an ambition, and the Managing Partner briefs at most two of them per request. A single well-scoped agent beats a crowd of them on most tasks, and most multi-agent setups collapse under their own coordination cost. Coordination cost is real, unrecoverable, and paid every time.

**Ledger** is `ledger/`. When a run works, you save the executable steps rather than a prose note, so the next run replays instead of rediscovering. `ledger-save` writes the entry and `ledger-replay` runs it against a new case and stops at any step it cannot complete. Read `ledger/README.md`.

**Antenna** is `antenna/`. It watches the market against your ICP, records only what clears a stated relevance bar, and digests a period into at most three findings. It is willing to report that nothing happened, which surprises people who have used a market alerting tool before. That is the design: the fastest way to make this layer useless is to let it produce confident noise.

Underneath all of it, engagements are projects, quarters are milestones, stages are phases, and every bit of state is in a file. Close your laptop mid-task and the next session picks it up cold.

### Where to read next

- `ETHOS.md` - the five principles the whole thing runs on. Short.
- `playbooks/metered.md` - why your clients price the hour, and what to sell instead. Twenty playbooks live in `playbooks/` and this is the one to read first.
- `LIFECYCLE.md` - the eleven stages of a practice, all eleven built, with the exit test for each.
- `INTEGRATIONS.md` - six optional tools. None is required, and the burner-account warning at the top is not optional reading.
- `.state/engagements.md` - the pipeline format, every notes key the chains pass state through, the `prospect` to `client` transition, and the artefact directories.
- `clients/README.md` - the per-client record created at stage 05, and what each file in it is for.
- `brand/README.md` - the one document template, the tokens file, and the contract other stages code against.
- `ledger/README.md` - the entry format, and what makes a run worth saving.
- `PRACTICE.md` - the template, plus a worked example at the bottom.

### Licence

MIT. Copyright (c) 2026 Ali Shan.
