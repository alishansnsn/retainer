# BRAND

One template, one tokens file, one worked example. Everything a client receives as a document comes through here.

The point is not that the documents are beautiful. It is that they are **the same**. A client who has had four documents from you over four months should recognise the fourth before reading a word of it, and a practice whose proposal, session pack and evidence note look like three different firms is quietly telling the buyer it is one person with three templates.

```
brand/
  tokens.typ      colour, type, page, wordmark. Edit this.
  document.typ    the layout and the helpers. Import this, do not copy it.
  example.typ     a real one-page note that compiles. Copy this to start.
  README.md       this file. The contract other stages code against.
```

## Day one

```bash
typst --version                                  # 0.13 or later
typst compile brand/example.typ brand/example.pdf
open brand/example.pdf
```

That is a finished document. Then open `brand/tokens.typ`, change `practice.name`, `practice.wordmark` and `colour.accent`, recompile, and it is yours. Two minutes, and nothing else in this directory needs touching.

`typst watch brand/example.typ` recompiles on save while you write.

If you do not have typst, `skills/deliverable/SKILL.md` has the manual fallback and it produces a document that is worse-looking and exactly as useful.

## The contract

Other stages depend on this and it is not changed casually.

### Import

```typst
#import "/brand/document.typ": document, q, measures, callout
```

The leading slash resolves from the repo root, so the import works from any directory. `brand/example.typ` uses the relative form because it sits alongside the template.

### The show rule

```typst
#show: document.with(
  title: "Month two",
  client: "Halbrook Foods",
  kind: "Note",
  date: "30 September 2026",
  author: "Ali Shan",
  reference: "halbrook-foods",
  summary: [ The answer, in three or four lines. ],
)
```

| Argument | Required | What it is |
| --- | --- | --- |
| `title` | yes | The document's own name. Four words at most. Also becomes the PDF title. |
| `client` | yes | Organisation name as they write it. Appears under the title and in every page footer. |
| `kind` | yes | One of `Note`, `Review`, `Evidence`, `Proposal`. Sets the label top right and nothing else. |
| `date` | yes | Written out for a human: `30 September 2026`. Filenames use `YYYY-MM-DD`, documents do not. |
| `author` | yes | Your name. PDF metadata only. |
| `reference` | no | The client `id`, or a document number. Sits after the client name. |
| `summary` | no | Content block. Rendered above the first heading at 11.5pt. **This is where the answer goes.** |

**Four kinds and there is no fifth.** `Note` is a session or month note. `Review` is a quarter or mid-point review. `Evidence` is a stage 07 case note. `Proposal` is a stage 04 proposal. A document that fits none of the four is usually a document that should have been an email.

`summary` is the one argument worth arguing about, and it exists because of `ETHOS.md` principle 3. Assume the reader reads the first four lines and nothing else. If those four lines do not contain the answer, the document has failed regardless of what is below them.

### Helpers

Three, and adding a fourth needs a reason.

```typst
#q(who: "Line Manager, Line 2")[
  "We used to find out at the end of the week."
]
```

A client's own words, lifted verbatim. Accent rule on the left, italic, attribution in tracked capitals underneath. **Never paraphrase into this.** It is the same rule `skills/session-note/SKILL.md` enforces on the markdown side and for the same reason: stage 07 lifts these into client-facing evidence, and a paraphrase promoted to a quote destroys the only asset the system builds.

```typst
#measures((
  ("Median changeover time", "71 min", "58 min", "Timed, 22-26 Sep 2026"),
))
```

The measure table. Four columns: name, baseline, now, source. Rows come straight from `clients/<id>/ledger.md`, one tuple per `## M<n>` block, in ledger order. An unavailable value is `"-"`, never an empty string, because a blank cell reads as zero.

```typst
#callout[ *Waiting on you.* Read access to the management accounts pack ... ]
```

The one thing the reader has to notice. One per document. Two callouts is zero callouts.

### What the template guarantees

- A4, or whatever `tokens.page.paper` says, with consistent margins.
- A masthead: wordmark and practice line on the left, kind and date on the right.
- A title block with a heavy accent rule under it.
- Three heading levels. Level 1 gets a hairline, level 2 is bold text, level 3 is a tracked-capitals tag.
- A footer on every page with the client, the confidentiality line and `n / total`.
- PDF metadata carrying `title` and `author`.

It does not guarantee page breaks, a table of contents, a cover page or a section numbering scheme. If a document needs those, it is too long. Read `ETHOS.md` principle 3 before adding them.

## Tokens

`brand/tokens.typ` is a single nested dictionary. `document.typ` reads from it and holds no literal colour or size of its own, so a rebrand is one file.

| Group | Holds |
| --- | --- |
| `practice` | `name`, `wordmark`, `line`, `logo`, `logo-height` |
| `colour` | `ink`, `paper`, `accent`, `muted`, `rule`, `wash` |
| `type` | `serif`, `sans`, `mono`, six sizes, `leading`, `spacing`, `track` |
| `page` | `paper`, `margin` |
| `confidentiality` | the footer line, or `none` |

**Five colour roles and that is deliberate.** A sixth colour in a client document is almost always a chart that wanted to be a slide.

**The logo is `none` by default and no image ships with this repo.** The default mark is the practice name set in tracked capitals, which never renders at the wrong size and never arrives pixelated. To use a real mark, put an SVG in `brand/` and set `logo: "logo.svg"`. The path resolves relative to `document.typ`.

**Fonts.** Typst bundles Libertinus Serif and DejaVu Sans Mono, so the defaults render identically on a machine with nothing installed and produce no warnings. `type.sans` is deliberately the same family as `type.serif`: the label role here is carried by capitals and letter-spacing rather than by a second typeface. If you own a sans, put it first in that list. Any family in a list that is not installed produces a compile warning and is skipped, so keep lists short.

## Rules for other stages

- **Import `document.typ`. Never copy it into a skill.** Two copies drift and then the fourth document does not look like the first three.
- **Never edit `document.typ` to change a colour, a size or a name.** That is what `tokens.typ` is for. If a change genuinely belongs in the layout, it belongs to every document this practice will ever send, and that is a decision worth making once and slowly.
- **Never add a fifth `kind`.**
- **Never put a credential, a portal login or an API token in a `.typ` file.** `INTEGRATIONS.md` is unconditional and a template is not an exception.
- **Never generate a document that has not been read by the user before it goes out.** `ETHOS.md` principle 5. `skills/deliverable/SKILL.md` stops at the file.

## Where the mechanics live

Generating, merging, stamping, splitting, and the manual fallback for a machine with no typst on it: `skills/deliverable/SKILL.md`.

When a document is the wrong answer entirely, which is most of the time: the same file, first section.
