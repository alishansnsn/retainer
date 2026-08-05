---
name: brand-kit
description: Interview the user once about colour, type, logo and how formal their client documents should read, then write brand/kit.json and sync brand/tokens.typ so every client-facing skill renders in the same identity - use straight after init, or when the practice rebrands.
license: MIT
compatibility: Requires a working directory and filesystem access. Built for Claude Code and similar agent CLIs.
---

# brand-kit

Four minutes, once, and every document this practice ever sends looks like it came from the same firm.

The alternative is what happens by default: branding gets asked for at the moment a proposal is due, answered in a hurry, answered differently the next time, and the client who has had four documents from you over four months cannot tell they came from one place. `brand/README.md` makes the argument at length. This skill is how the argument gets settled early enough to be free.

**Run it straight after `init`.** `init` interviews for the practice and writes `PRACTICE.md`. This interviews for how the practice looks and writes `brand/kit.json`. Doing it now costs four minutes. Doing it the night a proposal is due costs the proposal.

## What it writes

| File | What happens to it |
| --- | --- |
| `brand/kit.json` | Written. The single machine-readable identity file. `brand/page.md` reads it to render HTML. |
| `brand/tokens.typ` | Values updated in place, so the typst path keeps working unchanged. Structure and comments untouched. |

Nothing else is written. No skill is edited, no document is produced.

## Preflight

```bash
test -f brand/kit.json && echo "a kit exists - this is a rebrand, confirm before overwriting"
grep -c 'Your Practice' brand/tokens.typ    # 2 means tokens.typ is still the shipped placeholder
```

If `PRACTICE.md` section 1 is filled in, read it. The practice name and what they do are already there, and asking again reads as not having listened.

```bash
awk '/^## 1\./{f=1} /^## 2\./{f=0} f' PRACTICE.md
```

## The interview

Six blocks. One question at a time, and take the first answer. This is a document design, not a brand strategy engagement, and a practitioner who wanted a brand strategy engagement would have bought one.

Where a block has an obvious default, offer it as the answer and let them say no. "Sounds right" is a complete response and it is the response you want most of the time.

**1. Identity.** Practice name as it goes in a footer. The wordmark, which is the name in tracked capitals and has a hard limit of three words before it stops reading as a mark. One line under it saying what they do, not a slogan, or nothing at all. The author name for document metadata.

**2. Colour.** One accent, and everything else follows from it. Ask what the accent should be, offer the three starting points in `references/palette.md`, and derive the other five roles from the tables there. Six roles, no seventh. A seventh colour in a client document is a chart that wanted to be a slide.

Then: does anything they already own fix the accent? A website, a deck, a logo. If yes, take the hex from it rather than choosing a new one.

**3. Dark.** Client documents get read on phones in the evening. Derive a dark set from the light one using the mapping in `references/palette.md` and show both, or ask for `theme: light` if they want the document to look the same on every machine and are willing to have it glare at half their readers. Both is the default and it is nearly always right.

**4. Type.** One question: do you own a typeface, or have one you want used? Almost always no, and the default answer is good. `references/palette.md` holds the two stacks and why they are what they are. A typeface nobody has installed is worse than a common one set well.

**5. Logo.** A path to an SVG or PNG in `brand/`, or none. **None is the default and it is the better default for a solo practice.** A typographic wordmark never renders at the wrong size and never arrives pixelated on somebody's screen. If they have a real mark, take the path, and note that the HTML path needs it as a `data:` URI, which `brand/page.md` covers.

**6. Register.** How their client documents should read. Three options, and read them out as written:

| Register | Reads like | Use when |
| --- | --- | --- |
| `plain` | Short sentences. First person. "You now have a changeover time you can hold at 58 minutes." | Owner-managed businesses, operations, anything where the buyer signs the cheque themselves. The default. |
| `measured` | Full sentences, no contractions, roles rather than names. | Mid-market, a buyer who forwards documents to a finance function. |
| `formal` | Third person, no first person at all, every claim sourced in the sentence that makes it. | Regulated sectors, procurement, legal review, public bodies. |

Then the page size, which is `a4` or `us-letter` and is a fact about where their clients are, and the confidentiality footer line, which defaults to `Commercial in confidence` and can be dropped.

## Writing the kit

```json
{
  "version": 1,
  "updated": "<YYYY-MM-DD>",
  "practice": {
    "name": "<full name, appears in the footer>",
    "wordmark": "<THREE WORDS AT MOST>",
    "line": "<what you do, or null>",
    "author": "<name for document metadata>",
    "logo": null,
    "logo_height": "9mm"
  },
  "theme": "both",
  "palette": {
    "light": {
      "ink": "#161513", "paper": "#ffffff", "accent": "#1f4d46",
      "muted": "#6f6b64", "rule": "#dcd8d1", "wash": "#f5f3ef"
    },
    "dark": {
      "ink": "#e8e6e1", "paper": "#151413", "accent": "#7fb3a8",
      "muted": "#9b958c", "rule": "#33312e", "wash": "#1e1d1b"
    }
  },
  "type": {
    "serif": ["Libertinus Serif", "Georgia", "serif"],
    "sans": ["Libertinus Serif", "Georgia", "serif"],
    "mono": ["DejaVu Sans Mono", "ui-monospace", "monospace"]
  },
  "page": { "paper": "a4" },
  "confidentiality": "Commercial in confidence",
  "register": "plain"
}
```

Every key is required and every key has a value. `null` is allowed for `practice.line`, `practice.logo` and `confidentiality`, and nothing else. **Never leave a `FILL` marker in this file.** Downstream skills refuse to render when they find one, which is correct, and a kit that half exists is worse than no kit because it renders.

`theme` is `both` or `light`. `register` is one of the three above.

## Syncing tokens.typ

`brand/tokens.typ` stays the source of truth for the typst path and it keeps working exactly as it does now. Update values in place. Never restructure the file, never remove a comment, never add a key.

| In `brand/tokens.typ` | Set from |
| --- | --- |
| `practice.name`, `practice.wordmark`, `practice.line` | `practice.*` |
| `practice.logo`, `practice.logo-height` | `practice.logo`, `practice.logo_height` |
| `colour.ink` and the other five | `palette.light.*`, as `rgb("#......")` |
| `type.serif`, `type.sans`, `type.mono` | `type.*`, as a typst tuple |
| `page.paper` | `page.paper` |
| `confidentiality` | `confidentiality`, or `none` |

`brand/tokens.typ` has no dark palette and does not need one. Paper is paper.

```bash
typst compile brand/example.typ /tmp/brand-check.pdf && echo "typst path still compiles"
```

Skip that check without comment if typst is not installed. It is optional and `deliverable` says so.

## Verify

```bash
python3 -c "import json;k=json.load(open('brand/kit.json'));print(len(k['palette']['light']),k['theme'],k['register'])"
grep -c 'Your Practice' brand/tokens.typ    # 0
```

Then render one page and look at it. `brand/page.md`, any short note, both themes if the machine will switch. A palette that reads well as six hex values and badly as a page is a common outcome and thirty seconds finds it.

## Output format

```
Brand kit written: brand/kit.json

Practice: <name>
Wordmark: <WORDMARK>  Line: <line | none>
Accent: <hex>  Theme: <both | light>
Type: <serif family>  Logo: <path | none, typographic wordmark>
Page: <a4 | us-letter>  Register: <plain | measured | formal>

tokens.typ: synced, <n> values updated
typst example: <compiles | typst not installed, skipped>

Next: run any of proposal, deliverable, case, session-note, invoice or
quarter-close and the document comes out in this identity.
```

## Rules

- Never ask more than the six blocks. A seventh question is a brand strategy engagement and nobody bought one.
- Never invent a hex the user did not choose or agree to. Offer, then take the answer.
- Never add a seventh colour role.
- Never put a typeface in the stack that is not either bundled with typst, installed on their machine, or a generic family. A font nobody has is a font nobody sees.
- Never restructure `brand/tokens.typ`. Values only.
- Never edit `brand/document.typ`, `brand/page.html` or any SKILL.md from here.
- Never write a logo path that does not exist on disk.
- Never leave `brand/kit.json` and `brand/tokens.typ` disagreeing. Same run, both files.
- Never rerun this silently over an existing kit. A rebrand changes every document the practice sends next, and it is a decision, not a step.

## Judgement the user has to make, not you

- The accent. You can narrow it to three defensible options and say what each one signals. The choice is theirs and they will look at it for years.
- Whether to commit to light only. A document that looks identical everywhere has a real argument behind it, and so does one that respects the reader's machine.
- The register. It is a read on their buyer, not on their writing.
- Whether the logo they own is good enough to use. A weak mark on a well-set page is worse than no mark, and only they can decide that about their own logo.
- Whether to drop the confidentiality line. Some sectors require it and some clients read it as theatre.

## Further

`references/palette.md` for the colour method, the three starting points, the dark mapping and two worked kits.

`brand/page.md` for what the kit becomes: the HTML template, its contract and the path to PDF.
`brand/README.md` for the typst path, which the sync above keeps alive.
`brand/language.md` for how the words inside the identity have to read.
