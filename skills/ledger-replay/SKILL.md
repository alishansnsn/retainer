---
name: ledger-replay
description: Find a saved ledger entry that matches a new case, run its steps against the new subject, repair any step whose assumptions no longer hold, and verify the result rather than assuming the replay worked - use before rediscovering a method you have already solved.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# ledger-replay

The ledger only pays when something reads it. This is the reader.

Given a new case, find the entry that already solved this class of problem, run its steps against the new subject, and prove the output is real before anybody acts on it.

Two failure modes to design against, and the second is the dangerous one. A replay that stops at step 4 costs ten minutes. A replay that runs all nine steps against a page that changed shape in March and returns a confident, empty, plausible answer costs a week.

## Reads

- `ledger/README.md` for the schema and the manual replay procedure this skill automates.
- `ls ledger/` and the `RUN.md` of any candidate entry.
- `steps.md` of the entry being replayed.
- Whatever the entry's own steps name. Nothing else.

Do not read `PRACTICE.md` or `.state/` unless a step in the entry names a section. The entry is the brief.

## Step 1 - Find the entry

```bash
ls ledger/
grep -H '^- reusable_for:' ledger/*/RUN.md
grep -H '^- do_not_reuse_for:' ledger/*/RUN.md
```

Match the new case against `reusable_for`, not against the directory slug. The slug names the instance the entry was written from. `reusable_for` names the class it replays on, and the class is what you are matching.

| Result | What to do |
| --- | --- |
| One entry matches | Go to step 2 |
| Two or more match | Take the one whose `ran:` date is most recent. Say which others you passed over. |
| None match | Stop. Say no entry covers this and name the closest one and why it does not fit. Do not stretch an entry to fit. |

Then read `do_not_reuse_for` before anything else, which is what `ledger/README.md` tells you to do and what everybody skips. If the new case matches that line, the entry does not run. Say so and stop.

## Step 2 - Assumption check, before a single step runs

An entry is a set of claims about the world on the day it was written. Check the load-bearing ones first, because checking them costs two minutes and finding out at step 8 costs an hour.

Walk `steps.md` and list every assumption in it. Then test each one.

| Assumption type | The check |
| --- | --- |
| A URL | Fetch it. Does it resolve, and is it still the same kind of page? |
| A named filter or field | Does that field still exist on the page, with that name? |
| A named tool or command | Is it installed and does the verb still exist? |
| A source that needs a login | Is the session live? Use the burner account, never the main one. |
| A date window | Does "the last 30 days" still make sense for this case, or does the new subject need a different window? |
| A count or range | Is the new subject plausibly the same size as the one the entry was written from? |
| A judgement rule | Does the rule still express what the user would decide today? |

Report the check before running:

```
Assumptions checked: <n>
Holding: <n>
Broken: <n> - step <n> (<one line>), step <n> (<one line>)
```

If more than half the assumptions are broken, this is not a replay. Say so, stop, and treat the case as a fresh run that `ledger-save` may write a new entry from.

## Step 3 - Run the steps, exactly, and stop at the first one you cannot complete

Substitute the new subject wherever the entry uses an angle-bracket parameter, and nowhere else. Then follow the numbered steps in order.

Rules while running:

- Follow the step as written. Do not improve it mid-run. An improved step that was never checked is an unverified method with a verified method's reputation.
- Record the output each step names. `ledger/README.md` requires every step to name its output precisely so a replay can be checked part-way, so check part-way.
- When a step names an expected range and the actual figure is outside it, that is a stop, not a shrug. Go to step 4.
- When you reach a step prefixed `JUDGEMENT:`, apply the recorded rule. If the rule does not decide the case in front of you, stop and ask the user. Never invent a rule extension and carry on quietly.
- Never substitute a different source for a source that has gone. That is a repair and it belongs in step 4, where it gets written down.

## Step 4 - When a step's assumptions no longer hold

`ledger/README.md` is explicit: fix the step rather than working around it, and update `steps.md` in the same session. An entry that drifts out of date is worse than no entry, because you will trust it.

Three outcomes. Pick one deliberately and tell the user which.

**Repair.** The method is sound and one detail moved. The directory is at a new URL, the field is now called something else, the register changed its export format. Fix the step, run on, and rewrite that step in `steps.md` before the session ends. Say what changed and why in the replay line (step 6).

**Fork.** The step fails because the new case is genuinely a different class, not because the world moved. Do not bend the entry. Stop, run the case fresh, and let `ledger-save` write a second entry. Then add the distinction to the original entry's `do_not_reuse_for` so the next replay does not repeat this.

**Retire.** The method depended on something that no longer exists at all: a source that closed, a tool that was withdrawn, a register that stopped publishing. Do not delete the entry. Set `worked: no` in `RUN.md`, and write the cause into `do_not_reuse_for` in full. A diagnosed failure is the one kind of failure `ledger/README.md` keeps, and it stops three future people walking into the same wall.

One repair per run is normal. Three repairs in one run means the entry is decaying, and the honest move is to run the case fresh and save a new entry rather than patch this one a fourth time.

## Step 5 - Verify, because a completed replay is not a successful one

Never report a replay as successful because the steps ran. Three checks, all of them, before any verdict.

**Check 1 - the entry's own verification step.** The last numbered step of `steps.md` says how the original run knew it worked. Run it. If it does not pass, the replay did not succeed, however clean the run looked.

**Check 2 - volume against the record.** Compare the new count against the `output:` field in `RUN.md`. Within roughly half to double is normal variation between subjects. Outside that band, say so and explain it before continuing. Zero rows is always a failure, never a finding, until you have checked that the source has content for this subject at all.

**Check 3 - sample against source.** Take three items from the output at random and confirm each one against the source the step named. Not the search page. The page the fact is actually on. If any of the three does not check out, the replay failed and the output does not get used.

Then one verdict, in these words:

| Verdict | Means |
| --- | --- |
| `replayed clean` | All steps ran as written, all three checks passed |
| `replayed with repairs` | All three checks passed, and `n` steps were repaired and rewritten |
| `stopped at step n` | A step could not be completed and was not repairable in this session |
| `failed verification` | Every step ran and at least one check did not pass. The output is not used. |

`failed verification` is the verdict this whole step exists for. A run that completes and does not verify is the expensive failure, and it looks exactly like success until somebody acts on it.

## Step 6 - Record the replay

Append one line to the bottom of the entry's `steps.md`, under a `## Replays` heading, creating the heading on the first replay.

```markdown
## Replays

- 2026-08-14 - input "<the new subject>" - replayed with repairs - steps 3, 6 rewritten - 28 rows, verified 3 of 3
```

One line per replay, newest last. It exists so the next person can see whether this entry is holding up or decaying, which is a judgement you cannot make from a single run.

Repairs also rewrite the step itself in place, in the same session. The replay line records that it happened. The step records what it now says.

If the replay produced an artefact worth keeping, it goes in the entry's `output/` directory with the date in the filename, on the same personal-data rule as `ledger-save` step 2.

## Output format

```
Entry: ledger/<stage>-<skill>-<slug>/
Matched on: <the reusable_for line>
do_not_reuse_for: checked, does not apply

Assumptions: <n> checked, <n> broken
Steps: <n> of <n> completed
Repairs: <n> - step <n> (<what changed>)

Verification
  entry verification step: <pass|fail>
  volume: <n> against <the RUN.md output figure> - <in band|out of band, why>
  sample: <n> of 3 confirmed against source

Verdict: <replayed clean|replayed with repairs|stopped at step n|failed verification>

Next: <the single next action, or the reason the output is not usable>
```

## Rules

- Never run an entry without reading `do_not_reuse_for` first.
- Never stretch a `reusable_for` class to cover a case it does not cover. The cost of a wrong entry is a whole run plus the confidence that came with it.
- Never work around a broken step. Repair it, fork it, or retire it, and write down which.
- Never report success on step completion alone. Only the three checks in step 5 decide that.
- Never treat zero results as a valid replay outcome without proving the source has content for this subject.
- Never leave a repaired step unwritten at the end of the session.
- Never edit `RUN.md` fields other than `worked:` and `do_not_reuse_for:`, and only in the retire case.
- Use a burner account for any source that needs a platform login. Platform automation risks restriction or a permanent ban, so use a secondary account you can afford to lose and never the one your professional reputation lives on. Named sessions exist to keep them apart. See the burner section at the top of `INTEGRATIONS.md`.

## Judgement the user has to make, not you

- Whether a near-match entry is close enough to run. You can show the `reusable_for` line and the difference. They decide, because they know what the difference costs.
- Repair, fork or retire, when a step breaks. All three are defensible and the choice depends on how often they expect this case again.
- Whether an out-of-band volume is a real difference between subjects or a broken method. That is sector knowledge.
- Whether a judgement rule still expresses what they would decide today. Rules age faster than URLs.
