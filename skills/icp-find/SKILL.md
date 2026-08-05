---
name: icp-find
description: Turn a described market into a list of named prospect organisations written into state - use when the user wants to find prospects, build a lead list, work out who to approach, or asks where their next clients are.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# icp-find

A described market goes in. A list of named organisations comes out, filtered against the anti-ICP, written into `.state/engagements.md`.

Target 20 to 25 rows per run. Not 200. A solo practice can write five real first messages a week, so a list of 200 is a list you will never work, and it will make you feel productive while nothing happens.

## Reads

Sections 2 and 3 of `PRACTICE.md`. Section 9 for the warm-route step.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

If section 2 contains `[[FILL:` markers, stop and run `icp-define`.

## Step 1 - Build the search grammar

Convert section 2 into search strings. Write them out before searching anything, and show them to the user.

Four lists:

- **Sector terms** - how the industry describes itself, plus how outsiders describe it. Both. Trade bodies and job ads use different words for the same thing.
- **Role titles** - the exact buyer titles from section 2, plus the two or three common variants. "Group Operations Director", "Operations Director", "Director of Operations".
- **Size qualifiers** - revenue band, headcount band, number of sites, whatever the sector actually publishes.
- **Geography** - regions, not countries, if the sector clusters.

Then the crossings you will actually run, for example:

```
"chilled food manufacturer" "Operations Director" UK
site:companieshouse.gov.uk "ready meals" SIC 10850
"food manufacturing" "private label" trade association members
```

Show the grammar to the user and ask for one correction. They know their sector's vocabulary better than any search will infer it.

## Step 2 - Warm routes first, always

Before any search, read section 9 and ask:

> Of the organisations you already have a route into, which ones match the ICP you just wrote?

Anything with a warm route beats anything without one by a wide margin. A referred conversation converts at a multiple of a cold one, and it costs less to produce. Work this list to exhaustion before spending a minute on cold discovery.

Add these rows first, with the route recorded in the notes section of `.state/engagements.md`.

## Step 3 - Pick a path

Default to manual. It is slower and it produces better rows, because the filtering happens while you read rather than afterwards.

Use OpenOutreach when the manual path is what is limiting you, and when you have accepted its compliance load. Read `INTEGRATIONS.md` first, including the two warnings.

### Path A - Manual (default, no integrations needed)

Work these sources in this order. The order is by yield per hour, not by convenience.

1. **Trade association member directories.** Highest yield source in most B2B sectors and almost nobody uses it. Members are pre-filtered by sector and often by size. Find the association, find `/members`, read the list.
2. **Statutory registers.** Company registries let you filter by industry code, turnover band and region. In the UK, the public company register and its SIC codes. Most countries have an equivalent. Free, structured, and current.
3. **Conference speaker and sponsor lists.** Last three years of the sector's main events. Speakers are senior and identifiable. Sponsors tell you who sells into this market, which is your best source of warm routes later.
4. **Award shortlists.** Sector awards publish shortlists with company names and often the specific achievement, which doubles as a signal for `signal-watch`.
5. **Trade press supplier and buyer listings.** Industry publications run directories and annual rankings.
6. **Public tender and procurement registers.** Tells you who is spending and on what.
7. **Podcast and webinar guest lists.** Senior people who have already demonstrated they will talk to strangers.
8. **Professional network search** on the role titles from step 1, filtered by company size and region.
9. **Competitor case studies.** Who your competitors publish about tells you who buys this category. Approach the ones whose engagement clearly ended.

For each candidate record: organisation name, sector, size evidence, source URL, and the buyer role title if the source shows it.

Delegate this to the researcher agent (`agents/researcher.md`) with a brief naming the sources, the crossings from step 1, and a row cap. It returns a sourced table and writes nothing.

### Path B - OpenOutreach

**Use a burner account.** Platform automation risks restriction or a permanent ban, so point it at a secondary account you can afford to lose and never at the one your professional reputation lives on. Named sessions exist to keep them apart. Read the burner section at the top of `INTEGRATIONS.md` first, and note the credentials rule there: this skill never reads, copies or echoes the tool's env file.

1. Confirm it is installed and configured. See `INTEGRATIONS.md`.
2. Open the Django admin and create a `Campaign`. Fill the target market description from section 2 and the offer description from section 4.
3. Run lead discovery. Do not enable sending. Discovery and address resolution only.
4. Export the leads.
5. Then apply steps 4 and 5 below, exactly as in path A. The tool does not know your anti-ICP.

## Step 4 - Filter against the anti-ICP

For every candidate, walk section 3 line by line. One fail is a rejection.

Record rejections with the reason. Do not silently drop them. The rejection log stops you rediscovering the same unsuitable prospect next quarter, and it tells you whether a filter is doing real work or quietly excluding your whole market.

```
Rejected:
- Merridale Group - PE-backed, acquired 2026-03 - filter 1
- Santon Foods - USD 8m revenue - below size band
```

If more than 60 per cent of candidates fail, the search grammar and the ICP disagree. Say so and stop. Fix one of them before continuing.

## Step 5 - Dedupe and write

1. Check every survivor against existing `id` values in `.state/engagements.md`. Match on normalised name, not exact string. "Halbrook Foods Ltd" and "Halbrook Foods" are one row.
2. Generate the `id`: lowercase, hyphens, no legal suffix. `halbrook-foods`.
3. Append rows in the documented nine-column format:
   - `type`: `prospect`
   - `stage`: `02`
   - `next_action`: `Find the <buyer role title> and a route in`
   - `due`: today plus 7 days
   - `last_touch`: `-`
   - `value`: expected fee from section 5, or `-`
   - `signal`: `-`
4. Add a notes block per prospect with the source URL and the size evidence. The URL is what makes the row auditable in three months.
5. Never edit an existing row's `stage` or `last_touch` from this skill.

## Step 6 - Save the run

If the run worked, write a ledger entry. See `ledger/README.md`. Save the search grammar, the sources that produced rows, and the sources that produced nothing. The second list is worth as much as the first and nobody ever writes it down.

## Output format

```
Market: <one line>
Grammar: <n> crossings run
Candidates found: <n>
Rejected: <n> (<top reason>)
Written: <n> prospects to .state/engagements.md
Warm routes among them: <n>

Highest-yield source: <name> (<n> rows)
Dead sources: <names>

Next: run enrich on the <n> new prospects.
```

## Rules

- Never write a prospect row without a source URL in the notes.
- Never guess a company's size. No size evidence means `UNKNOWN` in the notes, and it stays a candidate rather than a row.
- Never scrape anything behind a login or in breach of a site's terms. Published directories and registers only.
- Never collect a personal email address in this skill. That is `enrich`, and it is a separate decision with separate rules.
- Stop at 25 rows. If you have 80 good candidates, write the best 25 and keep the rest in the notes section under a heading `backlog`.
- Never let a warm route sit below a cold row in priority.

## Judgement the user has to make, not you

- Whether a borderline organisation is in the size band. Sector-specific and often not published.
- Whether to relax a filter to fill a thin list. Recommend against it and let them decide.
- Which warm routes they are actually willing to use. Some contacts they will not spend.
