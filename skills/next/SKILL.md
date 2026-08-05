---
name: next
description: Return the single highest-priority next action across the whole practice by reading state files - use when the user asks what should I do now, what is next, where should I start today, or opens a cold session and needs to resume.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# next

One answer. Not a list, not a dashboard, not options.

The user is asking this question because they have a limited window and too many open threads. Giving them five things back returns the problem to them unsolved.

## Reads

- `.state/quarter.md` in full
- `.state/engagements.md` in full
- Section 10 of `PRACTICE.md` for capacity:
  ```bash
  awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
  ```

Nothing else. This skill does not need the offer, the client history, or the rate card.

## Step 0 - Preflight

Run these in order. Any failure short-circuits everything below.

1. `.state/engagements.md` missing or has only the example row: return `Run init.`
2. `PRACTICE.md` has `[[FILL:` in section 2, 3 or 4: return `Run init and finish section <n>.`
3. `.state/quarter.md` has `[[FILL:` in `target_revenue`, `floor_revenue` or `focus_stage`: return `Fill .state/quarter.md before asking what is next. Three fields, two minutes.`
4. Any malformed row under `## Pipeline` in `.state/engagements.md`, meaning a row that does not yield nine columns: return the row and stop. Do not guess at a broken row.

## Step 1 - Load and normalise

Read only the table under `## Pipeline`. The tables above it document the format and are not data.

```bash
TODAY=$(date +%F)

# id, name, type, stage, next_action, due, last_touch, value, signal
awk -F'|' '
  /^## Pipeline/ {p=1; next}
  /^## / {p=0}
  p && /^\|/ && NF==11 && $2 !~ /^ *(id|-+) *$/ {
    for (i=2; i<=10; i++) gsub(/^ +| +$/, "", $i)
    print $2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8"\t"$9"\t"$10
  }' .state/engagements.md
```

Then:

- **Drop rows whose `type` is `declined`.** They are out of the pipeline and they never come back without a new dated signal, which is a decision the user makes, not this skill. See the `type` table in `.state/engagements.md`.
- Drop rows whose `next_action` starts with `HOLD:`.
- Drop rows whose `next_action` starts with `BLOCKED:`.
- For `WAITING:` rows, drop them unless `due` is not `-` and `due <= TODAY`. A waiting row whose date has passed is no longer waiting, it is a follow-up.
- Treat `-` in `due` as no deadline and `-` in `last_touch` as never contacted.

Drop by `type` first, before the prefix rules. Whoever sets `type: declined` also sets a `HOLD:` prefix as a second guard, so the two filters agree, but the type check is the one that is correct.

Also compute:

- `days_elapsed` = days from `starts` to today, and `days_total` = `starts` to `ends`, from `.state/quarter.md`
- `revenue_gap` = `target_revenue` minus `committed_revenue`
- `prospect_count` = rows where `type` is `prospect`. Declined rows never count.
- `client_count` = rows where `type` is `client`

## Step 2 - Apply the rules in order

First match wins. Stop there. Do not merge two rules into one answer.

**Rule 1 - Floor at risk.**
`committed_revenue < floor_revenue` and `days_elapsed / days_total > 0.5`.
Return the action that produces revenue soonest. Prefer, in order: a client row at stage `08`, a prospect at stage `04`, a client at stage `07`. Renewals and live conversations close faster than new pipeline, every time.

Within stage `04`, take the row furthest along the chain: a `close_plan` step beats a proposal sitting out, which beats a debrief waiting to be written, which beats a screen. The chain order is `screen`, `discovery-prep`, `discovery-debrief`, `proposal`, `objections`, `close-plan`, and the notes keys tell you where a row has got to.

**Rule 2 - A client is going quiet.**
Any `type: client` with `last_touch` more than 21 days ago, or `-`.
Return: contact that client. Losing a client costs several times what winning one earns, and the failure mode is always silence rather than an argument. Oldest `last_touch` first.

**Rule 3 - Overdue.**
Any row with `due < TODAY` and no prefix. Oldest `due` first. Tie-break on `value` descending.

**Rule 4 - A signal is going stale.**
Any prospect at stage `02` or `03` with a `signal` dated 14 days ago or less. Freshest signal first.
Perishable beats important. A signal at 25 days is worth a fraction of the same signal at 5 days, and no other work in the queue decays that fast.

**Rule 5 - Due today.**
Any row with `due = TODAY`. Highest `value` first.

**Rule 6 - The quarter's focus stage.**
Any row whose `stage` equals `focus_stage` from `.state/quarter.md`, tied to an unchecked outcome. Lowest stage code first, so the pipeline fills from the front.

**Rule 7 - Pipeline too thin.**
`prospect_count < 10` and `open_slots > 0`.
Return: `Run icp-find.` Ten is roughly the floor at which a solo practice can expect one conversation a month.

**Rule 8 - A client has no baseline.**
Any `type: client` where section 7 of `PRACTICE.md` shows `Baseline recorded? no` or `partial`, or where the row has no `baseline:` notes key.
Return: `Run baseline on <id>.` Newest client first, because a baseline decays: what is recoverable in week two is partly gone by month three.

This is the highest-leverage unglamorous action in the whole system. Without it the next fee conversation has no evidence behind it, and `proposal` caps the rung the whole practice can quote at. the `baseline` skill has a mid-flight section written for the case where the engagement is already running.

Two related checks belong to this rule and fire ahead of it, because both are cheap and both are what makes a baseline slip:

- A `type: client` at stage `05` with an `access_requested:` key whose `needed by` date has passed and no `baseline:` key. Return: chase the named grantor, not the buyer.
- A `type: client` at stage `05` whose `intake:` key reports an `UNKNOWN` count above zero and whose `kickoff:` key is absent. Return: close the blocking intake field. `data_owner` is the one that stops everything.

**Rule 9 - Nothing pressing.**
Return the highest-`value` row at the furthest-along stage, with its `next_action`.

**Rule 10 - Genuinely empty.**
No rows, or every row is waiting, blocked or held.
Return: `Nothing is waiting on you. Run progress to check that is true, then stop working.` Do not invent an action. Manufacturing work for an empty queue is how a practice ends up busy and unpaid.

## Output format

Exactly this. Nothing before it, nothing after it.

```
Next: <the action, imperative, one line>

Who: <name> (<id>)
Why: <one line. The rule that fired, in plain words, not the rule number.>
Time: <a realistic estimate>
Then: <what to update in .state/engagements.md when it is done>
```

If a skill runs the action, name it on the `Next` line: `Next: run outreach on halbrook-foods.`

## Rules

- One action. If two rules tie, take the one with the shorter time estimate. A completed small action beats an abandoned large one.
- Never return a menu, and never append "you could also".
- Never invent an action that is not derivable from the state files.
- Never suggest reading, thinking, planning or reviewing. Every answer is something with an outcome.
- Never suggest more client meetings as a way to protect a relationship. Rule 2 means send the one-page note. `ETHOS.md` principle 2.
- If the state files contradict each other, say which two lines disagree and stop. A confident answer from broken state is worse than no answer.
- Cold session with no prior context is the normal case, not the exception. Every answer must be derivable from the files alone.
