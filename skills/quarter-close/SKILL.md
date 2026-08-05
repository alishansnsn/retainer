---
name: quarter-close
description: Close a quarter against .state/quarter.md by reading what actually happened on disk - outcomes shipped, what was learned, which skills fired and which never did, and what to stop next quarter - and propose changes without applying any of them - use in the last week of a quarter, or when the user asks to close, review or plan the quarter.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# quarter-close

The quarter ends and the honest question is not "how did it feel". It is: what did this practice ship, what did it learn, and which parts of this system did nothing at all.

Every answer in this skill comes off disk. **Never ask the user what happened this quarter.** They will remember the last three weeks, the client who was difficult, and the proposal that landed. They will not remember the four prospects who went quiet in month one, and that is the part worth knowing. The files remember.

Run it in the last week of the quarter, before the next one is planned. It takes about forty minutes and most of that is reading.

## Nothing installs itself

This skill proposes. The user approves. **No part of RETAINER writes a new skill, edits an existing skill, installs an agent, deletes anything, or changes its own instructions on its own, at any point, for any reason.**

That rule exists because this is the stage where a system starts noticing gaps in itself, and noticing a gap is one short step from filling it. A system that rewrites itself unattended is a liability: it accumulates changes nobody reviewed, it drifts away from the thing the practitioner actually agreed to, and the first time anybody looks closely is the first time it has already gone wrong. The pattern of a meta-skill that proposes new specialists from observed gaps is a good pattern and it is only good with the approval step in it. See <https://github.com/revfactory/harness> for the shape of the idea. Adopt the pattern. Do not depend on that project, and do not adopt the unattended part if it ever grows one.

So step 7 writes proposals into a file. It does not create `skills/`, it does not touch `agents/`, and it never edits an existing skill. The user reads the proposals and does the work, or does not.

## Reads

This is the one skill that reads across the whole practice, and it is run by the Managing Partner for exactly that reason. `ETHOS.md` principle 4 routes context per task; a quarter close is the task whose scope is everything.

- `.state/quarter.md` in full: fields, outcomes and decisions.
- `.state/engagements.md` in full, including the notes block.
- Sections 7, 8 and 10 of `PRACTICE.md`.
- `ledger/*/RUN.md` and the `## Replays` blocks in `ledger/*/steps.md`.
- `antenna/digest-*.md`, if the antenna ran.
- Filenames in `drafts/`, `briefs/`, `proposals/`, `clients/`.

## Step 1 - Fix the boundaries

```bash
grep -E '^- (quarter|starts|ends|theme|focus_stage|target_revenue|committed_revenue|floor_revenue|open_slots|last_reviewed):' .state/quarter.md
```

Everything below is bounded by `starts` and `ends`. A date outside that window belongs to another quarter and is not counted here, however recent it is.

If `.state/quarter.md` still contains `[[FILL:` markers, stop and say which. Closing a quarter against an unfilled quarter file produces a report about nothing.

## Step 2 - Score the three outcomes, against evidence

Three outcomes, each one written to be checkable by someone who is not the user. So check them as that person would.

```bash
grep -n '^- \[' .state/quarter.md
```

For each outcome, find the file or the state key that proves it and name it. Then one of four verdicts:

| Verdict | Condition |
| --- | --- |
| `shipped` | The evidence exists on disk and is dated inside the quarter |
| `partial` | Some of the measurable end state is on disk, and you say exactly how much |
| `missed` | No evidence, and the quarter has ended |
| `unmeasurable` | The outcome as written cannot be checked from anything the system records |

`unmeasurable` is a finding about the outcome, not about the quarter. Write it down plainly, because an outcome that could never be checked was three months of unfalsifiable intent and the next quarter should not repeat the shape.

Never mark an outcome `shipped` on the user's say-so. If they believe it shipped and there is no evidence, that is either a missing record or an unmeasurable outcome, and both are worth more than a tick.

## Step 3 - The numbers

Straight from the files, no estimation, no interpolation.

```bash
# signed this quarter, from the notes block
awk '/^## Notes/{n=1} n' .state/engagements.md | grep -E '^- signed:'

# rows by type
awk -F'|' '/^## Pipeline/{p=1;next} /^## /{p=0} p&&/^\|/&&NF==11{print $4}' .state/engagements.md | sort | uniq -c

# declines and their reasons
awk '/^## Notes/{n=1} n' .state/engagements.md | grep -E '^- declined:'
```

Report: `committed_revenue` against `target_revenue` and `floor_revenue` as they stand in the quarter file, the count of rows that became `client` inside the window, the count that became `declined` inside the window with the reasons grouped, and the count of prospects added.

Where a figure is not on disk, write `UNKNOWN` and name the file that should have held it. `ETHOS.md` principle 1: an invented number destroys the only asset this system builds, and a close report is exactly where an invented number would look most at home.

## Step 4 - What actually fired

The usage audit, and the reason this skill does not ask the user to remember. Almost every skill leaves a dated trace, so read the traces.

```bash
# every notes key written this quarter, with counts
awk '/^## Notes/{n=1} n' .state/engagements.md \
  | grep -oE '^- [a-z_]+:' | sort | uniq -c | sort -rn

# artefacts, which carry their date in the filename
ls drafts/ briefs/ proposals/ clients/*/ ledger/ antenna/ 2>/dev/null
```

Then map each key and artefact back to the skill that writes it. The mapping is documented in the `Documented keys` table in `.state/engagements.md` and in the artefact directories table below it. It is not guesswork and it should not be treated as such.

| Skill | Fired if you find |
| --- | --- |
| `init` | `PRACTICE.md` exists with no `[[FILL:` in the sections a skill needs |
| `value-audit` | a `value-audit-<date>.md` file dated in the window |
| `icp-define` | a `Last updated` date inside the window on sections 2 or 3 |
| `icp-find` | new `prospect` rows, or a `### backlog` heading |
| `enrich` | `buyer:`, `blocker:`, `route:` or `address:` keys |
| `signal-watch` | `signal:` keys, or a `### watchlist` heading |
| `outreach` | files in `drafts/` |
| `follow-up` | `touch:` or `sequence:` keys |
| `referral-ask` | `referred_by:` keys |
| `linkedin-engine` | `engine_state:` or `engine_log:` keys |
| `screen` | `screen:` or `screen_flags:` keys |
| `discovery-prep` | `prep:` keys, files in `briefs/` ending `-prep-<date>.md` |
| `discovery-debrief` | `debrief:`, `stated_problem:`, `real_problem:`, `cost_of_inaction:` keys |
| `proposal` | `proposal:` keys, files in `proposals/` |
| `objections` | `objections:` keys |
| `close-plan` | `close_plan:` or `kill_date:` keys |
| `intake` | `intake:` keys, `clients/<id>/brief.md` |
| `contract` | `contract:` or `change:` keys |
| `welcome` | `welcome:` or `access_requested:` keys |
| `expectations` | `expectations:` or `expectation_break:` keys |
| `kickoff` | `kickoff:` or `renewal_risk:` keys, `clients/<id>/sessions/` |
| `baseline` | `baseline:` or `attribution:` keys, `clients/<id>/ledger.md` |
| `ledger-save` | new directories under `ledger/` |
| `ledger-replay` | `## Replays` lines in `ledger/*/steps.md` |
| `antenna-watch` | records in `antenna/feed.md` |
| `antenna-digest` | files matching `antenna/digest-*.md` |

Two honest limits, and state both in the report rather than working around them.

**`next` and `progress` write nothing.** They cannot be measured this way and a quarter where they never ran looks identical to one where they ran daily. Do not guess. Write `not observable` against both and leave it.

**File modification times are a weak fallback.** A repository that was cloned, copied or restored has uniform mtimes that mean nothing. Prefer the date inside the filename and the date inside the key. Use an mtime only when neither exists, and label it as an mtime when you do.

## Step 5 - What was learned

Four sources, in this order. Everything here is quoted from a file, not recalled.

1. **Ledger entries created and replayed.** Each new entry is a method the practice now owns. Each `## Replays` line that says `replayed with repairs` is a method that is decaying, and three repairs on one entry is a finding.
2. **Decline reasons, grouped.** Twelve declines with one reason is an `icp-define` problem. Twelve declines with twelve reasons is a `screen` problem. This is the single most informative block in the close and it costs one grep.
3. **`expectation_break:` and `renewal_risk:` keys.** What clients said would make this not worth it, in their own words, before anything went wrong. Read them next to what actually happened.
4. **Antenna digests.** What the market did, and whether any finding was acted on. A digest that produced findings nobody acted on is a signal about the digest, not about the market.

Write three to five learnings. Each one is a sentence with a file behind it. A learning with no file behind it is an opinion and it belongs in the decisions block of the next quarter file, where opinions are allowed and labelled.

## Step 6 - The skills report

Every skill in the repo gets one line and one verdict. This is the pruning report and it lives here, inside the close, because pruning is a quarterly judgement made against a quarter of evidence. There is no separate command for it, deliberately: a command that removes things is a command somebody runs on a bad afternoon.

| Verdict | Condition | What it means |
| --- | --- | --- |
| `fired` | Traces found this quarter | Nothing to decide |
| `not needed` | No traces, and its lifecycle stage did not come up | Correct. A stage 07 skill in a quarter with no re-cut is not a problem. |
| `needed and skipped` | No traces, and its stage did come up | The expensive one. Something got done by hand or not at all. |
| `never fired, two quarters` | No traces here and none in the previous close | A candidate to retire, proposed only |
| `not observable` | Leaves no trace by design | `next` and `progress` |

`needed and skipped` is the finding worth the whole exercise. A quarter with four signed clients and no `baseline:` key on any of them has just set the evidence ceiling on every proposal next year, and it shows up nowhere else.

**Nothing is deleted by this skill.** A retire candidate is written into the proposals block with the two quarters of evidence next to it, and the user decides. A skill that has not fired in two quarters may be the wrong skill or it may be the stage the practice has been avoiding, and those two look identical from the file system.

## Step 7 - Propose, and stop

At most three proposals. Each one carries the observed gap, with counts and dates, and the smallest thing that would close it. A proposal with no evidence line is not written.

Three shapes a proposal can take:

- **A skill that does not exist.** Name it, name the stage, name the gap, and quote the evidence. "Six rows sat at stage 04 past their kill date with no close, which is a `close-plan` follow-through gap, not a missing skill" is a better proposal than a new skill, and preferring the smaller fix is the point.
- **A specialist that does not exist.** Only when the gap is a context problem rather than a task problem: the same work kept being done badly because whoever did it was carrying the wrong slice. Ten agents is the firm on purpose and coordination cost is real, so an eleventh needs a stronger argument than "it would be tidier".
- **A change to something that exists.** A skill whose step nobody follows, a state key nobody writes, a bar set in the wrong place.

Then stop. Write them in the close note under `## Proposals`, each with `Approve? yes / no` on its own line, and leave them there. The user decides in the next planning session. Nothing in this repo acts on that block automatically, and the day something does is the day this system stops being trustworthy.

## Step 8 - Write the close note

```markdown
# Quarter close - <quarter> - <YYYY-MM-DD>

Theme: <from the quarter file>
Revenue: <committed> of <target>, floor <floor> - <cleared|not cleared>

## Outcomes

1. <outcome> - <shipped|partial|missed|unmeasurable> - evidence: <file or key>
2. <outcome> - <verdict> - evidence: <file or key>
3. <outcome> - <verdict> - evidence: <file or key>

## What shipped

<Three lines maximum. Signed engagements, baselines recorded, results proved.>

## What was learned

- <learning> (<the file it came from>)
- <learning> (<the file it came from>)
- <learning> (<the file it came from>)

## Skills

Fired: <n> - <names>
Not needed: <n> - <names>
Needed and skipped: <n> - <names, one line each on what got done instead>
Never fired, two quarters: <n> - <names>
Not observable: next, progress

## Stop doing

1. <one thing, with the evidence that it did not work>
2. <one thing>

## Proposals

1. <proposal> - gap: <evidence with counts and dates> - Approve? yes / no
2. <proposal> - gap: <evidence> - Approve? yes / no

## For the next quarter file

- theme: <suggestion, one sentence>
- three candidate outcomes: <one line each, each one checkable by a stranger>
```

Write it to `quarters/<quarter>-close.md`. Create the directory on the first close.

**Do not edit `.state/quarter.md` yourself.** Print the two changes the user should make - the one-line archive entry for the quarter that just ended, and the `last_reviewed` date - and let them apply both. The quarter file is ground truth and it is edited by the user or by `init`, not by a report about it.

## Step 9 - Render it

Two different documents and they must not be confused.

**The close note is internal.** It carries revenue against target, what was skipped and what to stop. Render it if the practitioner would rather read their own quarter as a set page than as markdown, which most people would. `brand/page.md` is the contract, `kind` is `Review`, and the file stays in `quarters/`. Nothing about it is sendable.

**A client quarter review is a different document**, written from that client's ledger and their three measures, and it is the one thing here a client ever sees. Same path, same `kind`, and `brand/language.md` governs every line of it. Run `brand-kit` first if `brand/kit.json` does not exist.

Never render the close note and hand it to a client. It contains the whole roster.

## Choosing what to stop

At most two things, and each one needs evidence that it did not work rather than a feeling that it was tiring.

| Evidence in the files | Candidate to stop |
| --- | --- |
| A channel in section 9 with no `route:` or `touch:` key attributable to it all quarter | That channel, for one quarter, and see what breaks |
| Sequences repeatedly closing at touch 4 with no reply | The fourth touch, and put the time into `referral-ask` |
| Prospects piling up at stage 02 with no stage 03 movement | Adding prospects, until the existing ones have been worked |
| A ledger entry repaired three times | That method, and run the case fresh |
| A digest whose findings were never acted on | The digest cadence, or the beats feeding it |
| `expectation_break:` on the same expectation across two clients | That expectation, and rewrite it in `expectations` |

Two, not five. A stop list of five is a list of things that will all still be happening in December.

## Output format

```
Quarter <quarter> closed: quarters/<quarter>-close.md

Outcomes: <n> shipped, <n> partial, <n> missed, <n> unmeasurable
Revenue: <committed> of <target> - floor <cleared|not cleared>
Signed: <n>   Declined: <n>   Prospects added: <n>

Skills: <n> fired, <n> not needed, <n> needed and skipped, <n> unused two quarters
Ledger: <n> entries created, <n> replays, <n> repairs

Stop doing: <n> proposed
Proposals: <n> written, 0 applied
Rendered: <quarters/<quarter>-close.html, internal | not rendered>

You do next:
  1. Apply the archive line and last_reviewed to .state/quarter.md
  2. Decide the proposals block
  3. Write the next quarter's three outcomes
```

## Rules

- Never ask the user what happened. Read the files and show them.
- Never mark an outcome shipped without a dated file or key behind it.
- Never invent, round up, or interpolate a revenue figure. `UNKNOWN` is the correct answer when the file is empty.
- Never delete a skill, an agent, a ledger entry, a client record or a declined row.
- Never edit `.state/quarter.md`, `PRACTICE.md`, or any skill file. Propose and print.
- Never write more than three proposals or more than two things to stop.
- Never count a trace dated outside the quarter window.
- Never present an mtime as evidence without saying it is an mtime.
- Never let a proposal appear without its evidence line.

## Judgement the user has to make, not you

- Whether a `needed and skipped` skill was skipped because it is the wrong skill or because the stage was being avoided. The file system cannot tell those apart and the remedy is opposite in each case.
- Whether to retire a skill that has not fired in two quarters. You supply the evidence, they decide, and nothing is removed without them.
- Which two things to stop. You can rank the candidates by evidence. They know which one is load-bearing in a relationship.
- Every proposal in step 7. All of them, individually, before anything is built.
- The next quarter's theme and its three outcomes. This skill suggests. The quarter is theirs.
