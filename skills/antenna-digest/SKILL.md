---
name: antenna-digest
description: Turn a period of antenna records into a one-page digest ranked by what would change a decision, discard the rest, and say plainly when the period produced nothing worth acting on - use monthly or quarterly to feed stages 01 and 02.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# antenna-digest

`antenna-watch` records. This reads a period of records and answers one question: **what, if anything, should change because of what happened out there?**

Most periods the answer is nothing, or one thing. A digest that reliably produces four findings a month is not reading the market, it is filling a template, and a template that fills itself is how a practitioner ends up steering on invented weather.

One page. Three findings at the absolute most. `ETHOS.md` principle 3: the digest competes for the same attention as everything else, and a long one does not get read, which makes a long one worth less than a short one regardless of what is in it.

## Reads

- `antenna/feed.md`, the records inside the period.
- Sections 2, 3 and 4 of `PRACTICE.md`, to know what a change would even mean.
- `.state/quarter.md`, for the theme, the focus stage and the open slots. A finding that cannot be acted on this quarter is ranked below one that can.

```bash
awk '/^## 2\./{f=1} /^## 5\./{f=0} f' PRACTICE.md
grep -n '^### ' antenna/feed.md
grep -c '^- digested: -$' antenna/feed.md
```

Not section 5, and no fee recommendations, for the same reason `antenna-watch` does not read it.

## Step 1 - Take the period

Default period is a month. A quarter works when the sweep runs fortnightly and the market is slow.

Take every record in `antenna/feed.md` whose `digested:` is `-` and whose date falls inside the period. Records already stamped with a digest date are not re-digested, ever. A finding that keeps reappearing in successive digests is how a single forum thread becomes a strategy.

Count them. If the period holds zero undigested records, go straight to the empty output in the output format section. That is a two-line job and it is finished.

## Step 2 - Group before you rank

Group the records by the `decision:` key rather than by beat. Two records that change the same decision are one finding with two pieces of evidence, and a digest that lists them separately has inflated the period by one.

The five decisions, from `antenna-watch`:

| Decision | Feeds | The skill that would act on it |
| --- | --- | --- |
| Who to target, or who to refuse | 02 | `icp-define`, then `icp-find` |
| What the offer says it produces | 01 | `value-audit` |
| What the practice can defend charging | 01 | `value-audit`, then the next `proposal` |
| Which channel is worth the week | 03 | `signal-watch` watchlist, `linkedin-engine` |
| An objection that now has to be answered | 04 | `objections` |

A group with one anecdote in it is not a finding. Discard it at this point rather than carrying it forward and ranking it low.

## Step 3 - Rank by what would change

Score each group on four tests. This is a ranking, so scores only matter relative to each other in this period.

**Reach.** How much of the ICP does it touch?

| Score | Test |
| --- | --- |
| 3 | The whole ICP as section 2 defines it |
| 2 | A named segment of it, or one buyer role |
| 1 | A handful of organisations that happen to be in it |

**Durability.** Will it still be true next quarter?

| Score | Test |
| --- | --- |
| 3 | Structural: regulation, consolidation, a permanent cost change |
| 2 | Likely to persist for two quarters |
| 1 | News. True this month, gone by the next. |

**Actionability.** Is there something to do about it inside the current quarter, at current capacity, from `.state/quarter.md`?

| Score | Test |
| --- | --- |
| 3 | A specific action exists, and it is under a day |
| 2 | An action exists and it is a project |
| 1 | Nothing to do until something else changes |

**Basis.** From the `basis:` keys in the group. `primary` scores 3, `secondary` 2, `anecdote` 1. Take the highest in the group, not the average, and name it.

**Rank = reach + durability + actionability + basis.** Sort descending.

Then cut, and the cut is the point of the skill:

| Rank | What happens to it |
| --- | --- |
| 10 to 12 | Goes in the digest, first |
| 8 or 9 | Goes in the digest if there is room in the three |
| 7 or below | Discarded. Not a footnote, not an appendix, not a "worth watching" line. |

**Discarded means gone from the digest.** The record stays in `antenna/feed.md`, where it can be found if the same thing recurs, and it does not consume a line of the user's attention now.

## Step 4 - Handle a contradiction

The feed is append-only, so a period can hold two records that disagree. That is not a defect to smooth over.

- Two `primary` sources that disagree: report both, say they disagree, and say which decision is now less safe than it looked. That is the finding.
- A `primary` source contradicting an earlier `anecdote`: the primary wins and the anecdote is not mentioned.
- Two `anecdote` records disagreeing: neither is a finding. Discard both and note that the question is open, in the counts line.

## Step 5 - Write the digest

```markdown
# Antenna digest - <YYYY-MM-DD> to <YYYY-MM-DD>

<n> records read. <n> findings. <n> discarded.

## 1. <the finding, stated as one sentence a client would understand>

**Evidence.** <source name>, <YYYY-MM-DD>, <primary|secondary|anecdote>. <url>
<Second source on the same line if the group has one.>

**Decision it changes.** <which of the five, and what it changes it from and to>

**Do this.** <one action, specific, with the skill that runs it>

**What would make this wrong.** <one line. The observation that would reverse it.>

## 2. <as above, only if it ranked 8 or more>

## Nothing else moved

<n> records discarded: <n> too narrow, <n> not durable, <n> nothing to do about it,
<n> anecdote only. They stay in the feed.
```

Two rules on that shape.

**"What would make this wrong" is not optional.** It is the line that keeps the digest honest, because a finding nobody could ever disprove is not a finding, it is a mood. Write the specific observation that would reverse the recommendation.

**"Do this" names one action and the skill that runs it.** Never a list of options, never "consider", never "monitor". If the honest action is that there is nothing to do yet, the item ranked 1 on actionability and probably should not have survived the cut.

Write the file to `antenna/digest-<YYYY-MM-DD>.md`, dated on the end of the period.

## Step 6 - Stamp and hand off

Set `digested: <YYYY-MM-DD>` on every record read, including the discarded ones. Discarded records are read records, and leaving them at `-` means the next digest reconsiders them, which is exactly the loop this skill exists to prevent.

Then hand off, and hand off means naming the skill and stopping. This skill proposes. It does not edit `PRACTICE.md`, it does not add prospects, it does not change the ICP, and it does not touch a rate. `ETHOS.md` principle 5: the recoverable option is the default, and a digest that quietly rewrites section 2 is not recoverable in any useful sense.

```
Next: <one line> - run <skill> on <what>.
```

## Output format

To the user, on screen, in addition to the file:

```
Digest: antenna/digest-<YYYY-MM-DD>.md
Period: <YYYY-MM-DD> to <YYYY-MM-DD>, <n> records

Findings: <n>
  1. <headline> - rank <n> - feeds stage <code>
  2. <headline> - rank <n> - feeds stage <code>

Discarded: <n>
Next: run <skill> on <what>.
```

When the period produced nothing that ranked 8 or above, the whole output is this and there is no file:

```
Period: <YYYY-MM-DD> to <YYYY-MM-DD>, <n> records read.
Nothing worth acting on. Highest ranked item scored <n> of 12 (<one line>) and stays in the feed.
Next: nothing from the antenna. <the next action from `next`>.
```

Say it once, in those words, and stop. Do not attach the near misses. Do not write the file anyway with a thin section in it. Do not add an encouraging sentence about the market being quiet. The value of a digest that says nothing is that the user believes the one that says something.

## Rules

- Three findings maximum, one page maximum, whatever the period contained.
- Never carry a discarded record into a later digest by leaving it unstamped.
- Never pad a thin period with context, background, or a summary of things that did not clear the bar.
- Never restate a finding from a previous digest. Check the last two before writing.
- Never turn `anecdote` evidence into a finding on its own.
- Never write a number into the digest that is not in a record, with a source, in the feed.
- Never edit `PRACTICE.md`, `.state/` or `.state/engagements.md`. Propose and name the skill.
- Never recommend a fee or a rate. Recommend running the skill that owns that decision.

## Judgement the user has to make, not you

- Whether a finding is worth acting on this quarter, given what `.state/quarter.md` already committed to. Ranking says it is available. Only they know what it displaces.
- Whether a durable market change should narrow the ICP or widen it. Both are defensible from the same evidence and the answer depends on their appetite.
- Whether a competitor's move is worth answering at all. Most are not, and answering every one is how a practice ends up positioned by other people.
- Whether the beats in `antenna-watch` are still the right six, when two consecutive digests find nothing.
