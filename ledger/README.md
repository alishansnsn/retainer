# LEDGER

Where runs that worked get saved as steps you can replay.

Two skills work this directory, both at stage 10. `skills/ledger-save/SKILL.md` writes an entry after a run worth repeating, and refuses to save anything that is not deterministic, parameterised and re-runnable. `skills/ledger-replay/SKILL.md` finds the entry that matches a new case, runs its steps, repairs the ones whose assumptions no longer hold, and verifies the result rather than assuming the replay worked.

Both implement the manual procedure at the foot of this file. That procedure is still the fallback and it is still worth knowing, because the writing is the valuable part and the skill only makes it faster.

## Why steps and not notes

The usual habit after a good run is to write a summary. "Found 40 prospects in the UK food sector, LinkedIn search plus the trade association directory worked well." Next quarter you read that and still have to rebuild the search from scratch, because the summary describes the outcome and not the method.

A ledger entry stores the method as steps precise enough to re-run. The exact search strings. The directory URL. The filter that removed the noise. The judgement call you made and the rule you used to make it.

The saving is measurable. Published work on step-reuse in agent systems reports orchestration cost falling by as much as 57 per cent when a run replays saved steps instead of rediscovering them. The reason is simple: replaying is cheap and rediscovering is not.

## Structure

One directory per saved run.

```
ledger/
  <stage>-<skill>-<slug>/
    RUN.md          required
    steps.md        required
    output/         optional, the artefact the run produced
```

Naming: lifecycle code, skill name, then a short slug describing the specific case.

```
ledger/02-icp-find-uk-chilled-manufacturers/
ledger/02-signal-watch-trade-association-feeds/
ledger/01-value-audit-first-pass/
```

## RUN.md

Metadata. Keep it to these fields, in this order.

```markdown
# 02-icp-find-uk-chilled-manufacturers

- skill: icp-find
- stage: 02
- ran: 2026-07-18
- input: "UK chilled food manufacturers, USD 40m to 120m revenue, private label"
- output: 34 named organisations, 22 passed the anti-ICP filter
- worked: yes
- cost: about 25 minutes, no paid tools
- reusable_for: any UK manufacturing sub-sector with a trade association
- do_not_reuse_for: markets with no trade body, where the directory step does nothing
```

`worked: yes` is the entry condition. Nothing goes in the ledger unless it produced a result you were willing to act on.

## steps.md

The method, as steps. Rules:

- Numbered, in order.
- Every step is either a command, an exact search string, or an instruction with no ambiguity left in it.
- Where a step needs your judgement, say so and write down the rule you used.
- Every step names its output, so a replay can be checked part-way.
- End with a verification step that says how you knew the run worked.

Good step:

> 4. Open the trade association member directory at `https://example-association.org/members`. Filter to members with `Manufacturer` in the category field. Copy company name and town into a table. Expect 60 to 120 rows.

Bad step:

> 4. Look at the industry association website for members.

### The `JUDGEMENT:` prefix

A step that needs your judgement says so with a fixed prefix, because `ledger-replay` looks for it to know where to stop and ask rather than guessing on your behalf.

```
7. JUDGEMENT: <the call>. Rule used: <the rule, stated so somebody else could apply it>. Output: <what exists after this step>.
```

The rule is the part that matters. A judgement call with no stated rule is not replayable by anyone, including you in six months.

### The `## Replays` heading

At the foot of `steps.md`, one line per replay, appended by `ledger-replay`. The entry schema in `RUN.md` does not change and nothing else in the file moves.

```markdown
## Replays

- 2026-08-14 - input "<the new subject>" - replayed with repairs - steps 3, 6 rewritten - 28 rows, verified 3 of 3
```

Whether an entry is holding up or quietly decaying cannot be judged from a single run. It can be judged from three lines here.

## What not to save

- Runs that failed, unless you write down the specific reason so you never repeat them. A failure with a diagnosed cause is worth keeping. A failure without one is noise.
- Anything containing a named individual, an email address, a phone number, or a client's confidential figures. Ledger entries are methods. Data stays in `.state/` and `PRACTICE.md`.
- One-off tasks you will never do again.

## Replaying by hand

This is what `ledger-replay` does, and it is what you do when you would rather do it yourself.

1. `ls ledger/` and find the entry whose `reusable_for` matches your case.
2. Read `RUN.md`. Check `do_not_reuse_for` before anything else.
3. Give your agent `steps.md` and the new input, and tell it to follow the steps exactly and stop at any step it cannot complete.
4. When it stops, fix the step rather than working around it, and update `steps.md` in the same session. An entry that drifts out of date is worse than no entry, because you will trust it.
