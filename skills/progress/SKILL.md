---
name: progress
description: Show every client and prospect with their stage, revenue against target, and what needs attention, on one screen - use when the user asks for a pipeline review, status, the board, where everything stands, or a Monday check.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# progress

The whole practice on one screen. Read it standing up.

One screen means 40 lines or fewer, including blanks. If the output runs longer, cut detail using the truncation rules below. A two-screen status report gets skimmed, which defeats the point of writing it.

## Reads

- `.state/engagements.md` in full
- `.state/quarter.md` in full
- Section 10 of `PRACTICE.md`:
  ```bash
  awk '/^## 10\./{f=1} /^## 11\./{f=0} f' PRACTICE.md
  ```

## Step 1 - Parse

Same parse as `next`. Only the table under `## Pipeline` is data.

```bash
awk -F'|' '
  /^## Pipeline/ {p=1; next}
  /^## / {p=0}
  p && /^\|/ && NF==11 && $2 !~ /^ *(id|-+) *$/ {
    for (i=2; i<=10; i++) gsub(/^ +| +$/, "", $i)
    print $2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8"\t"$9"\t"$10
  }' .state/engagements.md
```

Report malformed rows in the attention block rather than dropping them silently.

**Separate `type: declined` rows out before anything is computed.** They are not pipeline, they are not clients, and counting them in either number makes the board lie. They get one summary line at the bottom and nothing else. See the `type` table in `.state/engagements.md`.

## Step 2 - Compute

- `committed`, `target`, `floor` from `.state/quarter.md`
- `pct` = committed / target, as a whole number
- `days_left` = `ends` minus today
- `pipeline_value` = sum of `value` across all `type: prospect` rows, excluding `declined`
- `weighted_pipeline` = sum of `value x stage weight`, using: stage `02` = 0.05, `03` = 0.10, `04` = 0.30, `05` and above = 1.00
- Stage counts for prospects and for clients separately
- `declined_count` = rows where `type` is `declined`, and how many of those were set this quarter
- `stale_clients` = clients with `last_touch` over 21 days or `-`
- `overdue` = rows with `due < today` and no prefix
- `waiting_expired` = rows prefixed `WAITING:` whose `due` has passed

The weights are deliberately pessimistic. A stage `02` prospect is a name on a list. Weighting it at 5 per cent stops a long list of names looking like a business.

## Step 3 - Render

Fixed layout. Bar is 20 characters, `#` for filled, `.` for empty.

```
PRACTICE - 2026-Q3 - 62 days left

Revenue   [############........]  68%   USD 61,400 of 90,000
Floor     USD 45,000 - cleared
Pipeline  USD 214,000 raw / USD 31,700 weighted
Slots     1 open of 3

CLIENTS (3)
  06  Halbrook Foods        USD 29,000   touched 4d    Deliver
  06  Merren Provisions     USD 27,000   touched 11d   Deliver
  08  Fenwick Bakery        USD  9,000   touched 34d   Keep      <- quiet

PROSPECTS (18)
  04  Ashcote Dairy         USD 26,000   proposal out, due 08-06
  03  Loxley Foods          USD 24,000   draft ready
  03  Penhale Group         USD 30,000   WAITING: reply, due 08-02
  02  + 15 more at stage 02 (USD 121,000 raw)

NEEDS YOU (3)
  Fenwick Bakery      34 days silent - send the monthly note
  Ashcote Dairy       proposal 9 days out - chase
  Loxley Foods        draft written 2026-07-24, never sent

WAITING ON THEM (2)
  Penhale Group       reply, due 2026-08-02
  Tarn Provisions     intro from a contact, due 2026-08-05

QUARTER OUTCOMES
  [x] Two Margin Recovery engagements signed          (04)
  [ ] Every live client has a signed-off result       (07)
  [ ] Twenty enriched prospects in the pipeline       (02)

Declined this quarter: 4 - 2 screened out, 1 no reply, 1 stalled

Next: send Fenwick Bakery the monthly note.
```

Stage labels come from `LIFECYCLE.md`: 02 Find, 03 Reach, 04 Convert, 05 Onboard, 06 Deliver, 07 Prove, 08 Keep.

For stage `04` rows, the detail column says where in the Convert chain the row has got to, read from the notes keys: `screened`, `prep written`, `debriefed`, `proposal out`, `close plan live`, `contract out`. That is more useful than the stage code on its own, because stage `04` covers six skills and a row can sit in it for a month.

Stage `05` gets the same treatment for the same reason, read from its own notes keys: `intake done`, `welcomed`, `kicked off`, `baseline pending`, `baseline confirmed`. A stage `05` row with no `baseline:` key after three weeks is the most expensive silent problem the board can show, so it gets a mark of its own below.

The declined line is one line and it is never expanded. It exists so the board shows the whole quarter honestly rather than only the parts that are going well. Four declines and two signatures is a good quarter. Twelve declines and no signatures is a `screen` problem or an `icp-define` problem, and one line is enough to notice it.

## Truncation rules

Apply in this order until it fits 40 lines.

1. Collapse stage `02` prospects into a single `+ n more at stage 02` line, with their combined raw value.
2. Show a maximum of 8 named prospects, highest `value` first.
3. Cap `NEEDS YOU` at 5 lines, and add `+ n more` if there are more.
4. Cap `WAITING ON THEM` at 4 lines.
5. When the page is still too long, drop lines in this order and stop as soon as it fits: the declined line first, then the `Pipeline` line, then lines from `NEEDS YOU`.

Never truncate `QUARTER OUTCOMES`. There are only ever three.

## Marks

| Mark | Condition |
| --- | --- |
| `<- no baseline` | client at stage `05` or above with no `baseline:` key, or section 7 says `no` or `partial` |
| `<- quiet` | client, `last_touch` over 21 days |
| `<- overdue` | `due` before today, no prefix |
| `<- stale` | prospect with a `signal` over 30 days old |
| `<- blocked` | `next_action` prefixed `BLOCKED:` |
| `<- broken row` | row does not yield nine columns |

At most one mark per line. Priority is the order above.

`<- no baseline` sits at the top of that list deliberately. Every other mark describes something that is going wrong now. That one describes a fee conversation that will go wrong in six months, and it is the only problem on the board that gets harder to fix every week it is left.

## Rules

- One screen. This is a hard limit, not a preference.
- Never show more than three sections of prospects. Group and count the rest.
- Never omit a `NEEDS YOU` item to save space.
- Never total the pipeline without also showing the weighted figure. An unweighted pipeline is the most flattering and least useful number in a practice.
- Never list declined rows individually. One count line, with the reasons grouped.
- Never include a declined row in `pipeline_value`, `weighted_pipeline`, or any stage count.
- Never colour, decorate, or add symbols beyond the marks above.
- End with the `Next:` line, and take it from the `next` skill's rules so the two skills never disagree.
- If `.state/quarter.md` is unfilled, render everything else and put `Quarter not set - fill .state/quarter.md` where the header block would go.
