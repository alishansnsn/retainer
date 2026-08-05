# ENGAGEMENTS

Every client and every prospect. One row each. This file is the pipeline.

`next` and `progress` parse this file. Most other skills write to it, from `icp-find` at the front of the pipeline to `end` when an engagement closes. Keep the format exactly as documented or those skills break.

## Format

A single pipe-delimited table. Nine columns, in this order, always present.

| # | Column | Rules |
| --- | --- | --- |
| 1 | `id` | Lowercase slug, no spaces, unique, stable forever. Derive from the name: `halbrook-foods`. |
| 2 | `name` | Organisation name as they write it. |
| 3 | `type` | One of `prospect`, `client`, `past`, `declined`. Nothing else. |
| 4 | `stage` | Two-digit lifecycle code from `LIFECYCLE.md`: `02` to `08`. Nothing else. |
| 5 | `next_action` | One imperative sentence. Starts with a verb. Optional prefixes below. |
| 6 | `due` | `YYYY-MM-DD`, or `-` if there is no date. |
| 7 | `last_touch` | `YYYY-MM-DD` of the last real contact, or `-` if never. |
| 8 | `value` | Fee or expected fee, with currency: `USD 29000`. Use `-` if unknown. |
| 9 | `signal` | Short trigger event plus its date: `new ops director 2026-07-14`. Use `-` if none. |

### The four `type` values

| Value | Means | Who sets it |
| --- | --- | --- |
| `prospect` | In the pipeline, not signed | `icp-find` creates it, `referral-ask` and `linkedin-engine` also create it |
| `client` | Signed and live | `close-plan`, or `contract` when there is no close plan, on countersignature |
| `past` | Was a client, engagement has ended | `end`, or the user |
| `declined` | Out of the pipeline and never became a client | `screen`, `follow-up`, `close-plan` |

Three conventions about these values, all of them load-bearing and none of them obvious.

**`past` is not `declined`, and the difference costs money.** `declined` means never became a client, and `icp-find` and `screen` read it as an exclusion. A past client filed as `declined` is removed from the referral and list-building work where they are worth the most. `renew`, `end` and `agents/retention-analyst.md` each carry this as a rule and this is the canonical statement of it.

**`past` rows stay in the working queue.** `next` and `progress` drop `declined`, not `past`. `end` sets a past client's `next_action` to `Run referral-ask on <id>` with a real `due` date and no prefix, deliberately, so the ask surfaces on the day it is due rather than being parked with the dead rows.

**A second engagement inside an existing account gets its own row.** The id is `<client-id>-<slug>` and it gets its own `clients/<id>/` directory. The pipeline holds one row per engagement, not one per organisation, which is why there is no parent column: `expand` writes the link in both directions in the `expansion:` key instead. The id rules above apply unchanged - unique, stable, lowercase slug.

### The `prospect` to `client` transition

The only transition that changes what the rest of the system does with a row, so it is documented here rather than in one skill.

It happens on **countersignature**, never on a verbal yes and never on a contract that has been sent. One skill writes it, and it is whichever one is in the room when the countersignature lands: `close-plan` if a close plan is live, `contract` if there is not one. Both write the same fields.

| Field | Becomes |
| --- | --- |
| `type` | `client` |
| `stage` | `05` |
| `next_action` | `Run welcome on <id>` |
| `due` | the day after countersignature |
| `value` | the fee actually signed, which may not be the option 2 figure |

Plus two notes keys, `signed:` and `contract:`, and a new row in section 7 of `PRACTICE.md` with `Baseline recorded? no`.

Nothing else changes. **No tenth column was added and none is needed.** Everything stage 05 records goes in the notes block under the keys below, and the per-client material that does not fit a key goes in `clients/<id>/`. `progress` weights stage `05` and above at 1.00 already, and `next` rule 8 fires on the `Baseline recorded? no` in section 7 until `baseline` has run.

`intake` and `contract` both run while the row is still `prospect` at stage `04`, because a contract has to exist before there is a signature to record.

`declined` is the stop state. It covers a prospect you screened out, a sequence that ran out of touches, a proposal that was refused, and a close plan that died. The reason always goes in the notes under `declined:`. The row is never deleted, because the point of the row is that future you does not rediscover the same unsuitable prospect next quarter.

`next` and `progress` both drop `declined` rows from the working queue. As a second guard, whoever sets `type: declined` also sets `next_action` to `HOLD: declined - <reason>`, so a parser that has not been told about the new value still skips the row.

A `declined` row can be reopened. Set `type` back to `prospect` and put a genuinely new signal in the `signal` column, dated. Nothing else reopens it, and re-running a dead sequence on the same old signal is how a prospect list gets burned.

### Prefixes on `next_action`

| Prefix | Meaning | Effect on `next` |
| --- | --- | --- |
| none | Yours to do | Normal priority |
| `WAITING:` | Ball is with them | Skipped until `due` passes |
| `BLOCKED:` | Something must happen first | Skipped, but surfaced by `progress` |
| `HOLD:` | Deliberately parked by you | Skipped everywhere except `progress` |

**When two skills both want to set `next_action`, the later one defers.** During delivery this happens twice a month by design. `participation` sets it to "the one thing" when a client reads Thin or Absent, and `risk` sets it to the intervention at amber or worse. `risk` does not overwrite an action `participation` set in the same month. The general rule is the same everywhere: a skill that finds an action already set for this month by another skill adds a notes key and leaves the column alone.

### Parsing rules

- **Only the table under the `## Pipeline` heading is data.** The tables above it document the format. Start reading at `## Pipeline` and stop at the next `##`.
- Data rows are lines starting with `|` that are not the header row and not the `---` separator row.
- Split on `|`. A nine-column row yields 11 fields, because the leading and trailing pipes produce an empty field at each end. So `id` is field 2 and `signal` is field 10.
- Trim whitespace from every field.
- A row that does not yield exactly 11 fields is malformed. Report it, do not guess.
- Never reorder columns. Never add a tenth. Put anything extra in the notes section below the table, keyed by `id`.

```bash
# every data row, tab separated
awk -F'|' '
  /^## Pipeline/ {p=1; next}
  /^## / {p=0}
  p && /^\|/ && NF==11 && $2 !~ /^ *(id|-+) *$/ {
    for (i=2; i<=10; i++) gsub(/^ +| +$/, "", $i)
    print $2"\t"$3"\t"$4"\t"$5"\t"$6"\t"$7"\t"$8"\t"$9"\t"$10
  }' .state/engagements.md
```

```bash
# only the rows that are mine to act on and are due
awk -F'\t' -v today="$(date +%F)" '
  $5 !~ /^(WAITING|BLOCKED|HOLD):/ && $6 != "-" && $6 <= today
'
```

---

## Pipeline

| id | name | type | stage | next_action | due | last_touch | value | signal |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| example-co | Example Co | prospect | 02 | Find the operations lead and a route in | 2026-08-04 | - | USD 25000 | new site opening 2026-07-22 |

Delete the example row when you add your first real one. Keep the header and separator rows.

---

## Notes

Free text, one block per `id`. Anything that does not fit a column goes here. `progress` reads the headings, not the prose, so keep the heading format.

Nothing in this section is parsed by `next` or `progress` beyond the `###` headings. It is read by the skill that wrote it and by the skill downstream of it. Keep the keys exactly as written below, because the Convert chain passes state through them.

### Documented keys

One `key: value` line each, lowercase key, colon, space. A key with no value yet is simply absent. Skills append, they do not rewrite the block.

| Key | Written by | Read by | Shape |
| --- | --- | --- | --- |
| `buyer` | `enrich` | everything downstream | `<name>, <exact title>, in post since <YYYY-MM> (source: <url>, confidence: <high\|medium\|low>)` |
| `blocker` | `enrich` | `screen`, `objections`, `close-plan` | `<name>, <exact title> (source: <url>)` |
| `route` | `enrich`, `referral-ask` | `outreach`, `follow-up` | `<warm\|semi-warm\|public\|cold> - <the evidence>` |
| `address` | `enrich` | `outreach`, `follow-up` | `<address> (source: <url>, basis: <lawful basis>)` |
| `signal` | `signal-watch` | `outreach`, `discovery-prep` | `<description> (<YYYY-MM-DD>, <type>, freshness <n> x relevance <n> = <n>)` |
| `referred_by` | `referral-ask` | `screen`, `discovery-prep` | `<client-id> (<YYYY-MM-DD>, <introduction\|name>)` |
| `touch` | `follow-up` | `follow-up`, `discovery-prep` | `<n> of <max> - <YYYY-MM-DD> - <channel> - <the angle used>` |
| `sequence` | `follow-up` | `follow-up`, `next` | `live, touch <n> of <max>, next <YYYY-MM-DD>` or `closed - <reason> (<YYYY-MM-DD>)` |
| `engine_state` | `linkedin-engine` | `linkedin-engine`, `screen` | one of `cold`, `engaged`, `connected`, `conversation` |
| `engine_log` | `linkedin-engine` | `linkedin-engine` | `<YYYY-MM-DD> - <comment\|connect\|reply> - <what it was about>` |
| `screen` | `screen` | `discovery-prep`, `proposal` | `fit <n>/12, nightmare <n> - <proceed\|decline> (<YYYY-MM-DD>)` |
| `screen_flags` | `screen` | `objections`, `close-plan` | comma-separated tell names that fired |
| `prep` | `discovery-prep` | `discovery-debrief` | `briefs/<file> (<YYYY-MM-DD>)` |
| `debrief` | `discovery-debrief` | `proposal`, `objections`, `close-plan` | `briefs/<file> (<YYYY-MM-DD>)` |
| `stated_problem` | `discovery-debrief` | `proposal`, `objections` | one line, their words |
| `real_problem` | `discovery-debrief` | `proposal`, `objections` | one line, your reading |
| `cost_of_inaction` | `discovery-debrief` | `proposal`, `objections` | `<number and currency> per <period> - <stated\|inferred\|UNKNOWN> - <basis>` |
| `budget` | `discovery-debrief` | `proposal` | `<number or band> - <stated\|inferred\|UNKNOWN>` |
| `decision` | `discovery-debrief` | `proposal`, `close-plan` | `signs: <name, title> / blocks: <name, title> / process: <one line> / date driver: <one line>` |
| `proposal` | `proposal` | `objections`, `close-plan` | `proposals/<file> (<YYYY-MM-DD>) - <n> options - rung <L0-L4> - <low fee> to <high fee>` |
| `objections` | `objections` | `close-plan` | `proposals/<file> (<YYYY-MM-DD>)` |
| `close_plan` | `close-plan` | `next`, `progress` | `proposals/<file> (<YYYY-MM-DD>) - signature target <YYYY-MM-DD>` |
| `kill_date` | `close-plan` | `close-plan` | `<YYYY-MM-DD>` after which the row goes `declined` |
| `declined` | `screen`, `follow-up`, `close-plan` | `icp-find`, `screen` | `<reason> (<YYYY-MM-DD>)` |
| `signed` | `close-plan`, `contract` | `intake`, `contract`, `welcome` | `<option name> - <fee> (<YYYY-MM-DD>)` |
| `intake` | `intake` | `contract`, `welcome`, `kickoff`, `baseline` | `clients/<id>/brief.md (<YYYY-MM-DD>) - <n> of 22 fields, <n> UNKNOWN` |
| `contract` | `contract` | `next`, `progress` | `<documenso\|manual> - <out\|countersigned> (<YYYY-MM-DD>) - <signer or file>` |
| `change` | `contract`, `expand` | `contract`, `expand`, `renew`, `end` | `<one line result> - <fee> (<YYYY-MM-DD>) - <agreed\|declined>` |
| `welcome` | `welcome` | `kickoff` | `drafts/<file> (<YYYY-MM-DD>) - <n> of 3 sent` |
| `access_requested` | `welcome` | `next`, `kickoff`, `baseline` | `<system> to <name, title> (<YYYY-MM-DD>) - needed by <YYYY-MM-DD>` |
| `expectations` | `expectations` | `kickoff`, `session-prep`, `between` | `clients/<id>/brief.md (<YYYY-MM-DD>) - sent <date>, agreed <date\|pending>` |
| `expectation_break` | `expectations`, `session-note`, `between` | `expectations`, `risk`, `renew`, `end` | `<which one> - occurrence <n> (<YYYY-MM-DD>) - <what changed>` |
| `kickoff` | `kickoff` | `baseline`, `session-prep`, `session-note` | `clients/<id>/sessions/<file> (<YYYY-MM-DD>) - <n> of 3 measures captured` |
| `renewal_risk` | `kickoff` | `risk`, `renew`, `end` | `"<their verbatim answer>" (<YYYY-MM-DD>)` |
| `baseline` | `baseline` | `next`, `measure`, `attribute`, `risk` | `clients/<id>/ledger.md (<YYYY-MM-DD>) - <n> measures, as of <YYYY-MM-DD> - confirmed <yes by <role>\|no>` |
| `attribution` | `baseline` | `attribute`, `case`, `renew`, `end` | one line, the claim ceiling decided before the result existed |
| `session` | `session-note` | `session-prep`, `between`, `case`, `risk` | `clients/<id>/sessions/<file> (<YYYY-MM-DD>) - <n> decisions, <n> open, <n> quotes` |
| `between` | `between` | `session-prep`, `between` | `<nudge \| month note> (<YYYY-MM-DD>) - <one line> - <reply needed \| no reply needed>` |
| `deliverable` | `deliverable` | `next`, `case`, `end` | `clients/<id>/deliverables/<file> (<YYYY-MM-DD>) - <kind>, <n> pages - <typst \| manual>` |
| `recut` | `measure` | `attribute`, `case`, `value-audit`, `renew` | `clients/<id>/ledger.md (<YYYY-MM-DD>) - <n> of <n> measures, as of <YYYY-MM-DD> - identical <n>, bridged <n>, not measurable <n> - signed <yes by <title>\|verbal\|no>` |
| `window_overlap` | `measure` | `attribute`, `case` | `M<n> <n> of <n> months` |
| `confounders_observed` | `measure` | `attribute` | one line each, verbatim, tagged `(in week-one list)` or `(new)` |
| `attribution_final` | `attribute` | `case`, `proposal`, `renew` | `<the defensible sentence, one line> - confidence <strong\|working\|weak> (<YYYY-MM-DD>)` |
| `case` | `case` | `proposal`, `referral-ask`, `renew`, `end` | `clients/<id>/evidence/<file> (<YYYY-MM-DD>) - internal - external <granted\|conditions\|refused\|not requested> - <n> section 8 rows` |
| `consent` | `case` | `case`, `proposal`, `end` | `<state> (<YYYY-MM-DD>) - <title> - scope <...> - until <YYYY-MM> - conditions: "<verbatim>"` |
| `participation` | `participation` | `next`, `attribute`, `risk`, `renew` | `<n>/12 - <band> (<YYYY-MM-DD>) - <the one thing> - trend <up\|flat\|down <n>>` |
| `risk` | `risk` | `renew`, `expand`, `end`, `next` | `<n>/18 <green\|amber\|red\|gone> (<YYYY-MM-DD>) - <highest-scoring signal>` |
| `renewal` | `renew` | `next`, `progress`, `expand`, `end` | `<opened\|offered\|signed\|declined> - <term or fee> (<YYYY-MM-DD>)` |
| `expansion` | `expand` | `renew`, `next` | `<new-row-id \| change note \| declined> - <one line result> (<YYYY-MM-DD>) - <proposed\|agreed\|declined\|refused>`, and on the new row `from <client-id> (<YYYY-MM-DD>) - <one line result>` |
| `ended` | `end` | `referral-ask`, `icp-define`, `progress` | `<completed\|not renewed\|ended by us\|ended by them> (<YYYY-MM-DD>) - clients/<id>/close-<YYYY-MM-DD>.md` |
| `advocate` | `end` | `referral-ask`, `next` | `yes - referral-ask due <YYYY-MM-DD>` or `no - <reason>` |
| `invoice` | `invoice` | `chase`, `revenue`, `forecast`, `next`, `progress` | `<ref> - <currency and amount> - raised <YYYY-MM-DD>, due <YYYY-MM-DD> - <draft\|sent\|part-paid\|paid\|written-off> (<YYYY-MM-DD>) - <route>` |
| `chase` | `chase` | `chase`, `revenue`, `next` | `<ref> - rung <n> of 5 (<YYYY-MM-DD>) - next rung <YYYY-MM-DD>` |
| `suspended` | `chase` | `next`, `progress`, `revenue`, `forecast`, `capacity` | `<ref> - work stopped (<YYYY-MM-DD>) - <the clause invoked>` |
| `load` | `capacity` | `capacity`, `forecast` | `<n> delivery hours per month - measured <YYYY-MM-DD> - <measured\|estimated>` |

The keys above stage 05 are the documented extension point doing its job. **No tenth column was added and none is needed.** A tenth column was considered for `signed` and rejected: it is read by three skills over about two weeks and then never again, which is exactly what the notes block is for. `invoice` and `chase` have the opposite shape, read repeatedly by five skills for as long as the money is outstanding, and they are still wrong as a column, because a client has many invoices and a column holds one value.

**Repeating keys.** `touch`, `change`, `expectation_break`, `session`, `between`, `deliverable`, `risk`, `invoice` and `chase` all repeat. One line per occurrence, appended, newest last, older ones never deleted, because the trend across three of them is the finding. `risk` in particular is only useful as a series: one amber reading is a bad month and three in a row is a client leaving. `suspended` and `load` are written once and updated by appending.

**Keys that appear on two rows.** `expansion` is written on the parent client's row and on the new engagement's row, in the two directions shown. That pair is what replaces a parent-id column.

Stage 10 writes no key here at all. Everything it records lives in `ledger/`, `antenna/` and `quarters/`.

Two headings rather than keys, both written once and reused: `### watchlist` holds the sector sources for `signal-watch`, and `### backlog` holds `icp-find` candidates that did not make the 25-row cut.

### Artefact directories

Files the skills write. All relative to the working directory. None of them are parsed, and each one is pointed at from a notes key so the chain can find it.

| Directory | Written by | Naming |
| --- | --- | --- |
| `drafts/` | `outreach`, `follow-up`, `referral-ask`, `between`, `chase` | `<id>-<YYYY-MM-DD>.md` |
| `briefs/` | `discovery-prep`, `discovery-debrief` | `<id>-prep-<YYYY-MM-DD>.md`, `<id>-debrief-<YYYY-MM-DD>.md` |
| `proposals/` | `proposal`, `objections`, `close-plan` | `<id>-proposal-<YYYY-MM-DD>.md`, `<id>-objections-<YYYY-MM-DD>.md`, `<id>-close-plan-<YYYY-MM-DD>.md` |
| `clients/` | `intake`, `contract`, `expectations`, `kickoff`, `baseline`, `session-note`, `deliverable`, `measure`, `attribute`, `case`, `participation`, `end` | `<id>/brief.md`, `<id>/ledger.md`, `<id>/sessions/<YYYY-MM-DD>-<slug>.md`, `<id>/deliverables/<YYYY-MM-DD>-<slug>.{typ,pdf}`, `<id>/evidence/<YYYY-MM-DD>-<slug>-internal.md`, `<id>/participation.md`, `<id>/close-<YYYY-MM-DD>.md` |
| `invoices/` | `invoice` | `<id>-INV-<NNNN>.md`, with the evidence page under a `## Evidence` heading in the same file |
| `antenna/` | `antenna-watch`, `antenna-digest` | `feed.md`, `digest-<YYYY-MM-DD>.md` |
| `quarters/` | `quarter-close` | `<quarter>-close.md` |
| `ledger/` | `ledger-save`, and any skill on a run worth replaying | see `ledger/README.md` |

`clients/` is the only artefact directory whose contents a later stage parses. `clients/<id>/ledger.md` is read and appended to by stages 07 and 08 and its format is fixed in `skills/baseline/SKILL.md`. The convention for the rest is in `clients/README.md`. Note that `clients/<id>/ledger.md` and the root `ledger/` directory are unrelated things that happen to share a word, and `clients/README.md` says so at more length.

Invoices sit at the root rather than under `clients/<id>/` on purpose. Invoice numbering is practice-wide and sequential, and `revenue` and `forecast` sweep every invoice in the practice rather than one client's, so the root directory makes both the numbering and the sweep trivial. No stage parses one client's invoices in isolation.

`antenna/feed.md` is append-only, one `### <YYYY-MM-DD> - <headline>` block per record, with the keys `source`, `published`, `beat`, `icp_field`, `decision`, `claim`, `basis`, `digested`. The `digested:` field is the only one written by anything other than the skill that created the record: `antenna-digest` stamps it with the digest date, including on records it discarded, so a later digest does not reconsider them. Nothing in `antenna/` or `quarters/` is parsed by another skill.

**Practice-level reports are dated files in the working directory root** rather than in a directory: `value-audit-<date>.md`, `capacity-<date>.md`, `revenue-<date>.md`, `forecast-<date>.md`, `time-audit-<date>.md`. The most recent one is found with `ls -1 <name>-*.md | tail -1`. They are per-practice, not per-engagement, which is why they are not keyed by `id`.

### example-co

Met at the sector conference. Two sites, adding a third. The operations lead is new in post, which is why the signal is dated. Warm route through a former colleague at their packaging supplier. Do not approach the owner directly, he refers everything down.
