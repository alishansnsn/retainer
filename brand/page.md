# The HTML page

The visual path. One template, `brand/page.html`, filled from `brand/kit.json`, producing a single self-contained `.html` file the practitioner can open, read, print and send.

This file is the contract. Six skills point at it and none of them carries a copy of the CSS: `proposal`, `deliverable`, `case`, `session-note`, `invoice`, `quarter-close`.

## Why this exists

A proposal that lands as markdown in a terminal reads as a draft, because it is one. The same words in a set page read as a document from a firm. Nothing in the argument changed, which is exactly the point `skills/deliverable/SKILL.md` makes about a well-set PDF beating a better argument in an email body.

The HTML path costs nothing to run. No install, no toolchain, no font licence. That matters more than it sounds, because the alternative to a rendered page is usually not a typeset page, it is markdown.

## HTML or typst

Both stay. They answer different questions.

| Reach for | When |
| --- | --- |
| **HTML**, this file | The default. The practitioner wants to look at the thing, send a link or a file, or print one copy. Anything under three pages. Anything a client reads on a phone. |
| **typst**, `brand/README.md` | The document is going to procurement, a legal function or an archive. Page breaks, exact margins and a repeating page footer with `n / total` matter. Long documents where typesetting earns its keep. |

You can run both from the same content and some documents are worth it. Most are not.

Neither path sends anything. Both stop at a file on disk. `ETHOS.md` principle 5.

## Preconditions

1. `brand/kit.json` exists and has no `FILL` value left in it. If it is missing, run `brand-kit` first, which takes about four minutes.
2. The document is one of the four kinds: `Note`, `Review`, `Evidence`, `Proposal`. There is no fifth. `deliverable` holds the table that decides whether it should be a document at all, and most of the time the answer is no.
3. The user reads the whole thing before it goes anywhere.

```bash
test -f brand/kit.json && ! grep -q FILL brand/kit.json && echo ok
```

## Render

```bash
mkdir -p clients/<id>/deliverables
cp brand/page.html clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.html
```

Then replace every `{{SLOT}}` in the copy. Nothing else in the file is edited.

### Slots from the kit

Read `brand/kit.json` once and fill these. Every one of them is a straight lookup, no judgement involved.

| Slot | From `brand/kit.json` |
| --- | --- |
| `{{INK}}` `{{PAPER}}` `{{ACCENT}}` `{{MUTED}}` `{{RULE}}` `{{WASH}}` | `palette.light` |
| `{{DARK_INK}}` and the other five `DARK_` slots | `palette.dark` |
| `{{SERIF_STACK}}` `{{SANS_STACK}}` `{{MONO_STACK}}` | `type.serif`, `type.sans`, `type.mono`, joined with commas |
| `{{PAPER_SIZE}}` | `page.paper` |
| `{{WORDMARK}}` `{{PRACTICE_LINE}}` `{{PRACTICE_NAME}}` `{{AUTHOR}}` | `practice.*` |
| `{{CONFIDENTIALITY}}` | `confidentiality`, or an empty string when it is `null` |

When `theme` is `light`, delete the whole `@media (prefers-color-scheme: dark)` block rather than filling it with the light values. A kit that commits to one look should produce a file that says so.

### Slots from the document

| Slot | What goes in it |
| --- | --- |
| `{{TITLE}}` | The document's own name. Four words at most. |
| `{{CLIENT}}` | The organisation, spelled the way they spell it. |
| `{{KIND}}` | One of the four. |
| `{{DATE}}` | Written for a human: `30 September 2026`. Filenames use `YYYY-MM-DD`, documents do not. |
| `{{REFERENCE}}` | ` - <client id or document number>`, including the leading separator, or an empty string. |
| `{{SUMMARY}}` | **The answer.** Three or four lines. |
| `{{BODY}}` | The document, as `h2` sections and the parts listed at the foot of `brand/page.html`. |

`{{SUMMARY}}` is the slot worth arguing about. `ETHOS.md` principle 3: assume the reader reads the first four lines and nothing else. If the answer is not in there, the document has failed regardless of what sits below it.

### Body parts

The commented block at the end of `brand/page.html` carries a working example of each. There are five and adding a sixth needs a reason.

| Part | Class | Rule |
| --- | --- | --- |
| Client verbatim | `blockquote.q` | Lifted from the `## In their words` block of a session note, unedited. Never write a new sentence into one. |
| Measure table | `div.scroll > table` | Rows come from `clients/<id>/ledger.md` in ledger order. An unavailable value is a hyphen, never blank, because a blank cell reads as zero. |
| The one thing to notice | `p.callout` | One per document. Two callouts is zero callouts. |
| Source line | `p.source` | Under any figure that is not in the table. Source and date, every time. |
| Wide anything | wrapped in `div.scroll` | Any table, any figure, anything with more than four columns. |

Delete both comment blocks from the copy, the instructions at the top and the reference parts at the foot, before the document goes out. A client should not receive the template's own notes to itself.

Verified on a filled copy of this template: it renders correctly in both light and dark, no unfilled slot survives substitution, and the print block produces a clean single page.

## What the template guarantees

- **Self-contained.** One file. All CSS in one `<style>` block, no stylesheet link, no font service, no remote image, no script. It renders identically on a machine with no network and inside a mail client with a strict content security policy. A logo is the only image, and it goes in as a `data:` URI or it does not go in.
- **Readable in both light and dark.** Six custom properties, redeclared under `prefers-color-scheme: dark`. The reader's machine decides.
- **No sideways scroll.** Wide content scrolls inside `.scroll`. The body never does, at any width.
- **Print ready.** A `@media print` block that forces the light palette, sets the page size from the kit, keeps table headers on every page and stops quotes and callouts breaking across a page. Same file, no export step.
- **Legible on a phone.** One column, a measure of about 34rem, type that steps down under 30rem.

It does not guarantee a repeating page footer with `n / total`, a cover page or a table of contents. Browsers will not do the first reliably and the other two mean the document is too long. Use typst, or cut it.

## HTML to PDF

Only when the document has to be a PDF. A file the client opens in a browser is a better artefact than a PDF most of the time, and it is the same file.

### Headless Chrome, which is already on the machine

No install, no dependency added to this repo, and it honours the `@media print` block above.

```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"   # macOS
# CHROME=$(command -v google-chrome || command -v chromium || command -v msedge)  # Linux

"$CHROME" --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.pdf" \
  "file://$(pwd)/clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.html"
```

Chromium, Brave and Edge take the same two flags. Check the file opened before you trust it, because a headless browser reports success on an empty page as readily as on a full one.

`--no-pdf-header-footer` drops the browser's own date and URL strip. Older builds spell it `--print-to-pdf-no-header`. If neither is accepted, the strip appears and the manual path below is faster than arguing with it.

### By hand, which is fine

Open the file in any browser, print, save as PDF. In the print dialog: margins default, background graphics on, headers and footers off. It takes twenty seconds and it produces the same document, because the `@media print` block is doing the work either way.

**Never upload a client document to a hosted converter.** The file carries their numbers, their staff names and sometimes their terms. The two paths above run on your own machine. `INTEGRATIONS.md` draws this line for every tool and a PDF converter is not an exception to it.

### Merging, stamping, splitting

Unchanged and still in `skills/deliverable/SKILL.md`. Those operate on PDFs that already exist, including files you did not produce.

## Where the file goes

```
clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.html    what was read
clients/<id>/deliverables/<YYYY-MM-DD>-<slug>.pdf     what was sent, when a PDF was needed
```

Keep both. The HTML because a correction is a two-line edit and a re-render, the PDF because it is the object the client holds, and in six months the question is what they received rather than what you meant.

A stage 04 proposal stays in `proposals/`, next to its markdown. A prospect has no client directory.

## Rules

- Never copy the CSS into a skill, a client directory or a second template. Copy the file, fill the slots.
- Never change a colour by editing `brand/page.html`. Colours live in `brand/kit.json`. `brand-kit` writes that file.
- Never add a link to a stylesheet, a font service, a script or a remote image. The whole guarantee is that there is one file.
- Never render a document with `FILL` values still in the kit. Placeholder branding is worse than plain markdown, because plain markdown does not claim to be a firm.
- Never put a credential, a portal login or an API token in a rendered file.
- Never use an emoji in a client document.
- Never write a number into the page without a source and a date. `ETHOS.md` principle 1.
- Never exceed the page limit for the kind. `deliverable` holds the table.
- Never send. This path stops at a file, every time. `ETHOS.md` principle 5.

Language rules for everything that goes in `{{SUMMARY}}` and `{{BODY}}`: `brand/language.md`. They are checkable and they are not optional.
