# QUARTER

The current milestone. One quarter, one theme, three outcomes. Rewrite it at the start of each quarter and leave the old one in the archive at the bottom.

`next` reads this file to decide what matters right now. `progress` reads it for the header line.

## Format

Two parseable blocks and one free block.

**Block 1 - fields.** Lines of the form `- key: value`. Keys are fixed. Never rename them, never remove one. Use `-` for empty.

**Block 2 - outcomes.** Markdown checkboxes, exactly three. `- [ ]` open, `- [x]` done. Each one names a measurable end state and a lifecycle stage in brackets.

**Block 3 - decisions.** Free list, newest first, each line dated. Not parsed. It exists so a cold session understands why the quarter looks like this.

`committed_revenue` means **booked and allocated to this quarter**: countersigned engagements, split by the share of their term that falls inside it. It is not cash collected and it is not work delivered. `revenue` reports all three, and it will say when this field and its own booked figure disagree. It proposes the correction and never applies one, because `next` rule 1 and the `progress` header both run on this field and a silently corrected number is worse than a wrong one.

```bash
# read a single field
grep '^- target_revenue:' .state/quarter.md | cut -d: -f2- | xargs

# count outcomes still open
grep -c '^- \[ \]' .state/quarter.md
```

---

## Fields

- quarter: 2026-Q3
- starts: 2026-07-01
- ends: 2026-09-30
- theme: [[FILL: one sentence. What this quarter is for.]]
- focus_stage: [[FILL: the lifecycle code you are mostly working in, e.g. 02]]
- target_revenue: [[FILL: number and currency]]
- committed_revenue: [[FILL: already signed for this quarter]]
- floor_revenue: [[FILL: the number below which you have a problem]]
- open_slots: [[FILL: how many clients you can still take]]
- selling_hours_per_week: [[FILL: number]]
- outreach_per_week: [[FILL: first messages you can write by hand]]
- last_reviewed: [[FILL: YYYY-MM-DD]]

## Outcomes

Three. Not four. Each one has to be checkable by someone who is not you.

- [ ] [[FILL: outcome 1, measurable]] (stage [[FILL: code]])
- [ ] [[FILL: outcome 2, measurable]] (stage [[FILL: code]])
- [ ] [[FILL: outcome 3, measurable]] (stage [[FILL: code]])

## Decisions

Newest first. One line each, dated.

- [[FILL: YYYY-MM-DD - what you decided and the reason, in one line]]

---

## Archive

Past quarters, most recent first. Copy the fields and outcomes block down here when you start a new quarter, and add one line saying what actually happened.

### 2026-Q2

[[FILL: or delete this heading if this is your first quarter]]
