# CLIENTS

One directory per signed client. Created at stage 05, read for the rest of the engagement and after it ends.

`.state/engagements.md` holds one row per client and prospect and it is deliberately narrow. Nine columns and a notes block cannot carry a scope boundary, a set of measure definitions, or eight months of session records, and they should not try. This directory is where the durable per-client material lives.

Nothing here is created before signature. A prospect has a row and a notes block and that is all.

## Structure

```
clients/
  <id>/
    brief.md        required, created by intake
    ledger.md       required, created by baseline
    participation.md   optional, created by participation
    close-<YYYY-MM-DD>.md   created by end, the final evidence pack
    sessions/       created by kickoff, appended to by session-note
      <YYYY-MM-DD>-kickoff.md
      <YYYY-MM-DD>-<slug>.md
    deliverables/   optional, created by deliverable
      <YYYY-MM-DD>-<slug>.typ
      <YYYY-MM-DD>-<slug>.pdf
    evidence/       optional, created by case
      <YYYY-MM-DD>-<slug>-internal.md
      <YYYY-MM-DD>-<slug>-external.md
    contract/       optional, the countersigned file and any change notes
```

`<id>` is the same slug as the `id` column in `.state/engagements.md`. Same value, forever, including after the engagement ends. A client directory is never renamed and never deleted, because the whole point of stage 07 is that a result stays provable years after the work stopped.

A second engagement inside the same organisation gets its own directory under its own id, `<client-id>-<slug>`, matching its own row in the pipeline. One directory per engagement, not one per organisation.

Invoices are not here. They live in a root `invoices/` directory, because numbering is practice-wide and sequential and `revenue` and `forecast` sweep across every client at once. The reasoning is in `.state/engagements.md`.

## Two things called ledger

Worth being clear about once.

`ledger/` at the root of the repo holds **replayable runs**. A method that worked, saved as steps. See `ledger/README.md`.

`clients/<id>/ledger.md` holds **the measures for one engagement over time**. The baseline, its definitions, the attribution position, and every later re-cut. It is a running account in the bookkeeping sense.

They are unrelated. Nothing reads both.

## brief.md

Written by `intake`, appended to by `contract` and `expectations`. Never rewritten wholesale.

Every field is `- key: value` on one line, lowercase key, colon, space. A field nobody has answered yet is written `UNKNOWN`, not omitted, because an absent field and an unanswered field are different problems and only one of them has an owner.

```markdown
# <Organisation> - <id>

- signed: <option name> - <fee> (<YYYY-MM-DD>)
- offer: <A or B, from section 4 of PRACTICE.md>
- starts: <YYYY-MM-DD>
- ends: <YYYY-MM-DD>

## Intake

- legal_entity: <registered name, company number>
- billing_contact: <name, title, email>
...

## Terms

- payment_schedule: <trigger and dates>
- quiet_clause: <the definition and the consequence>
...

## Expectations

- response_window_yours: <n working days>
- response_window_theirs: <n working days, and what happens on silence>
...
```

The three `##` headings are fixed. `intake` writes the first, `contract` the second, `expectations` the third. Each skill documents its own fields and names the skill that consumes each one.

## ledger.md

Written by `baseline`, appended to by `measure` and `attribute`. The format is documented in full in `skills/baseline/SKILL.md` and it is the one file in this directory that a later stage parses, so the shape matters.

Four parts: a header block of `- key: value` lines, one `## M<n>` block per measure with six required definition fields, a `## Re-cuts` table that starts empty and gains one row per measure per re-cut, and one dated `## Attribution - <YYYY-MM-DD>` block per attribution run, appended below the table.

The week-one `## Attribution` block written by `baseline` is never rewritten, which is exactly the point of the later ones being dated. The distance between the position taken before there was a result and the position taken after it is the evidence that the first one was honest.

Nothing rewrites a `## M<n>` block after it is confirmed. A definition that changes is a different measure and gets a new number. This is the whole reason the file exists.

## sessions/

One file per session, named `<YYYY-MM-DD>-<slug>.md`. `kickoff` writes the first. `session-note` writes every one after it, in the same format, and never rewrites one that exists. A correction is a line in the next note.

Every note carries the full set of open actions, including ones opened several sessions earlier, so the newest file in this directory is the complete open-action list for the engagement. `session-prep` depends on that and reads one file rather than all of them.

Chronological order comes from the filename, so the date goes first and it is always the date the session happened rather than the date it was written up.

## deliverables/

Created by `deliverable` and only when a client genuinely needs a document. Source and PDF side by side, both kept: the source so a figure can be corrected and the document regenerated, the PDF because it is the object the client actually has.

The template is in `brand/` and is imported, never copied. Nothing in this directory is parsed by a later stage.

## evidence/

Created by `case`. One internal named note, and only once consent has been explicitly granted, one external anonymised note. Neither is ever sent by a skill.

The consent state, its scope, its expiry and any conditions are recorded verbatim in the note and in the `consent` notes key. Silence is not consent, and the external note does not exist until the state is `granted` or `granted with conditions`.

## participation.md

Created by `participation`. A running table, one row per reading, appended and never rewritten, because the trend across three readings is the finding and a single score is an opinion.

**Never shown to the client.** It is an instrument for deciding whether an engagement can produce evidence, not a report card.

## `close-<YYYY-MM-DD>.md`

Created by `end`. The final evidence pack for the engagement: the closing comparison, what is provable and what is not, the handover, and the candidate claim row.

It is not parsed by anything. It is reachable from the `ended:` notes key, the same way every other artefact in this system is reachable.

## Rules

- Never put a credential, a password, a portal login or an API token in any file here. `INTEGRATIONS.md` is unconditional about this and a client directory is not an exception.
- Never put a personal contact detail here that the engagement does not need. A billing email is needed. A mobile number usually is not.
- Never delete a client directory when an engagement ends. Change the row in `.state/engagements.md` to `type: past` and leave the files.
- Never write a number into `clients/<id>/ledger.md` without its six definition fields. A number with no definition cannot be re-cut, and a measure that cannot be re-cut is not evidence.
- Never let `clients/<id>/brief.md` and the countersigned contract disagree. If they do, the contract is right and the brief gets corrected.
- Never rewrite or delete a row in the `## Re-cuts` table. A re-cut you later decide was wrong gets a new row saying so, and both stay.
- Never let a `## M<n>` block in `ledger.md` be edited by a delivery skill. Stage 06 reads that file and never writes to it, and the Delivery Lead agent has no Edit tool so that it cannot.
- Never produce the external file in `evidence/` before the consent state is granted, and never treat silence as consent.
- Never show a participation score to a client, and never let one reach a case note, a proposal or an invoice.
