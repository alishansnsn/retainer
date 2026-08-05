---
name: signal-watch
description: Find dated trigger events at prospects - funding, appointments, exits, hiring, results, public posts - and record them as signals in state; use for the weekly prospect sweep or when the user asks what is happening at their prospects or who to contact now.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# signal-watch

A signal is a dated event that gives you a reason to make contact this week rather than any week. Without one, a first message is about you. With one, it is about them.

Run this weekly. It takes 30 to 45 minutes once the watchlist exists.

## Reads

Sections 2 and 9 of `PRACTICE.md`. The trigger field in section 2 is the target, and everything else is context.

```bash
awk '/^## 2\./{f=1} /^## 4\./{f=0} f' PRACTICE.md
awk '/^## 9\./{f=1} /^## 10\./{f=0} f' PRACTICE.md
```

## Step 0 - Build the watchlist, once

First run only. Write it into the notes section of `.state/engagements.md` under a heading `watchlist` so every later run reuses it.

For the user's sector, find and record the URL of:

- The two or three trade publications that cover it
- The trade association's news page
- The main annual conference's news and speaker pages
- The statutory register's alert facility for company filings
- Two or three job boards the sector actually uses
- Any closed community or forum where buyers post
- Each prospect's own news or press page

Ten to fifteen URLs. This is the asset. The weekly run is just reading it.

## Step 1 - Sweep for signals

### With Agent-Reach

Ask your agent for the content and let it pick the route. Agent-Reach installs its own instructions, so there is no wrapper command to memorise. It reaches forums, social platforms, video, RSS and repositories that plain search cannot.

```bash
agent-reach doctor   # check which channels are live before you rely on them
```

Sources worth having it read that manual search will not reach well: Reddit and sector forums, professional network posts, podcast transcripts, YouTube conference recordings.

### Manual fallback (no integrations)

Everything below works with plain web search and fetch.

1. **Statutory filings.** Director appointments, resignations, charges, accounts. Dated by definition, which makes them the most reliable signals available. Set up register alerts for your prospect list once and they arrive by email.
2. **Company news pages.** Read each prospect's own newsroom. Slow, and it is the source with the fewest competitors reading it.
3. **Trade press search,** restricted to the last 30 days, by company name.
4. **Job boards.** A posting is a signal twice over: it says where the pain is, and the wording says what they think the fix is. A company hiring three continuous improvement managers has told you their margin problem out loud.
5. **RSS.** Most trade publications still publish a feed. Cheapest recurring source there is.
6. **Award shortlists and conference agendas,** published on a predictable annual cycle.
7. **Results and annual reports,** for anything that publishes them. Read the commentary, not the numbers.

Record which sources you could not reach. A gap you know about is manageable. A gap you assume away is not.

## Step 2 - Classify each signal

| Type | What it looks like | Where it shows up |
| --- | --- | --- |
| `money` | Raise, acquisition, disposal, refinancing, new facility | Filings, press releases, trade press |
| `people` | New senior appointment, promotion, departure, founder exit | Filings, appointment notices, professional network |
| `hiring` | Roles posted that reveal the problem | Job boards, careers page |
| `performance` | Results, margin commentary, profit warning, contract or listing lost | Results statements, trade press |
| `statement` | A post, talk, interview, podcast or forum comment where they name a problem | Social, podcasts, forums, conference video |
| `operational` | New site, product launch, recall, regulatory action, certification gained or lost | Regulators, trade press, company news |
| `peer` | A direct competitor did something they now have to answer for | Trade press |

`statement` is the highest-yield type and the one people ignore, because it is the only type where the prospect has told you the problem in their own words. Quote it back and the message writes itself.

## Step 3 - Score it

**Freshness**, from the date on the source.

| Age | Score | What to do |
| --- | --- | --- |
| 0 to 14 days | 3 | Act this week |
| 15 to 30 days | 2 | Act, and reference the event without pretending it just happened |
| 31 to 90 days | 1 | Context only. Not a reason to make contact by itself. |
| over 90 days | 0 | Dead. Do not use it. Referencing a five-month-old event reads as surveillance. |

**Relevance**, against the trigger in section 2.

| Test | Score |
| --- | --- |
| The signal is the trigger from section 2, or directly causes it | 3 |
| The signal makes the trigger more likely within two quarters | 2 |
| The signal is interesting and unconnected to why anyone hires this practice | 1 |

**Priority = freshness x relevance.** Sort descending.

| Priority | Action |
| --- | --- |
| 9 | Draft today |
| 6 | Draft this week |
| 4 | Queue |
| 3 or less | Record and leave it. Do not force it. |

A signal scoring 1 on relevance never gets used, whatever its freshness. "They raised money" is not a reason for a margin consultant to write. "They raised money to add two production lines" is.

## Step 4 - Write it back

For each prospect with a signal scoring 6 or above, update the row in `.state/engagements.md`:

- `signal`: short description plus the date, under 40 characters. `new ops director 2026-07-14`
- `next_action`: `Draft first contact from <signal type> signal`
- `due`: today plus 3 days for priority 9, plus 7 for priority 6
- Leave `stage` at `02`. It moves to `03` when a draft exists.

Add to the notes block:

```markdown
- signal: <full description> (<YYYY-MM-DD>, <type>, freshness <n> x relevance <n> = <n>)
  source: <url>
  the specific line worth quoting back: "<quote, if the type is statement>"
```

For prospects with no signal, leave the row alone. Do not manufacture one. A blank `signal` column is honest and `next` handles it correctly.

## Output format

```
Swept: <n> prospects, <n> sources
Sources unreachable: <names, or none>

Signals found: <n>
  priority 9: <n> - <ids>
  priority 6: <n> - <ids>
  priority 4 or less: <n>

By type: money <n>, people <n>, hiring <n>, performance <n>, statement <n>, operational <n>, peer <n>

Act now: <id> - <signal> (<date>)
Next: run outreach on the priority 9 list.
```

If nothing scored 6 or above, say so in one line and stop. A quiet week is a real result. Inventing a reason to write is how a prospect list gets burned.

## Rules

- Every signal carries a date and a source URL. No date means no signal.
- Never infer an event from the absence of one.
- Never treat a company's own marketing copy as a performance signal.
- Public sources only. Nothing behind a login that was not published to you.
- Use a burner account for any platform that needs a login. Platform automation risks restriction or a permanent ban, so use a secondary account you can afford to lose and never the one your professional reputation lives on. Named sessions exist to keep them apart. See the burner section at the top of `INTEGRATIONS.md`.
- Never record more than one signal per prospect in the `signal` column. Best one wins, the rest go in the notes.
- Never lower a freshness score to justify using an old event.

## Judgement the user has to make, not you

- Whether a signal is genuinely connected to their trigger. Sector knowledge, and the scoring depends on it.
- Whether a `statement` signal is safe to reference. Quoting someone's public post back at them lands well or badly depending on what they said and how public they meant it to be.
- Whether to act on a priority 4. Sometimes a thin signal plus a warm route beats a strong signal that is cold.
