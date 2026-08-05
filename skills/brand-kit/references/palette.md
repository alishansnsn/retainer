# Palette, type and two worked kits

Everything `brand-kit` needs and nothing it needs on the first screen. Read this when running blocks 2, 3 and 4 of the interview.

## The method

**One accent. Five supporting roles derived from it.** Not a palette in the design sense. Six values with jobs.

| Role | Job | How it behaves |
| --- | --- | --- |
| `ink` | Body text | Nearly black, never pure black. Pure black on pure white is harsh on a screen and looks cheap in print. |
| `paper` | The page | White, or a warm off-white if the accent is warm. |
| `accent` | Rules, headings, the quote bar, the kind label | The one decision. Dark enough to sit under body text without competing. |
| `muted` | Labels, footer, source lines, secondary numbers | Grey, tinted a few degrees towards the accent so it reads as related rather than as a default. |
| `rule` | Hairlines, table borders | Light. Visible, never structural. |
| `wash` | Callout fill, table header fill | Very light. If you notice it as a colour, it is too strong. |

The accent is the only choice with taste in it. The other five are arithmetic.

**Never a seventh.** A seventh colour in a client document is almost always a chart that wanted to be a slide, and a status column that wanted to be traffic lights. Status goes in words.

## Three starting points

Offer these three, by name, and let the user react. Reacting to something is faster and more honest than choosing from nothing.

### Slate green

Reads as: operations, manufacturing, anything measured. Serious without being corporate. This is the shipped default.

```
ink #161513   paper #ffffff   accent #1f4d46
muted #6f6b64  rule #dcd8d1   wash #f5f3ef
```

### Deep navy

Reads as: finance, professional services, a buyer who forwards documents upward. The safest of the three and the least distinctive.

```
ink #14161a   paper #ffffff   accent #17395c
muted #666d78  rule #d8dce1   wash #f2f4f7
```

### Burnt ochre

Reads as: independent, unmistakably not a consultancy with a partner track. Warm paper, warm grey. Harder to get wrong than people expect and it stands out in an inbox of blue.

```
ink #1a1512   paper #fffdfa   accent #8f3a16
muted #75695f  rule #e2d9d0   wash #f8f3ed
```

## Deriving from a colour they already own

When the user has a website, a deck or a logo, take the accent from it rather than choosing. Then check it and fix it if it fails.

Accent has to pass 4.5:1 against `paper`, because it sets headings and the kind label. Most brand colours picked for a website hero fail this, because a hero has a large type size and a document does not.

```python
def contrast(a, b):
    def lin(h):
        c = [int(h[i:i+2], 16) / 255 for i in (1, 3, 5)]
        c = [v / 12.92 if v <= 0.03928 else ((v + 0.055) / 1.055) ** 2.4 for v in c]
        return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]
    x, y = sorted([lin(a), lin(b)])
    return round((y + 0.05) / (x + 0.05), 2)

print(contrast("#1f4d46", "#ffffff"))   # 8.35, passes
```

If their colour fails, darken it until it passes rather than replacing it. It is still their colour and they will recognise it.

Targets, and these are the whole accessibility story for a document:

| Pair | Minimum |
| --- | --- |
| `ink` on `paper` | 12:1. Body text at 10.5pt has no margin for cleverness. |
| `accent` on `paper` | 4.5:1 |
| `muted` on `paper` | 4.5:1 |
| `ink` on `wash` | 12:1, because the callout carries the one thing they have to notice |

## The dark set

Client documents get read on a phone at nine in the evening. A page that ignores that is a page half the readers squint at.

Derive, do not invent:

| Role | From the light set |
| --- | --- |
| `paper` | Near black with the same warmth as `ink`. Never pure black, and never below `#0e0e0e`, because a pure black page on an OLED screen smears when it scrolls. |
| `ink` | The light `paper`, pulled down to about 90 percent lightness so it does not glare. |
| `accent` | The light accent, lightened until it passes 4.5:1 against the dark paper. Same hue, same saturation, more light. |
| `muted` | Mid grey, same tint as the light `muted`, passing 4.5:1. |
| `rule` | A shade above `paper`. Barely visible is correct. |
| `wash` | One step above `paper`, well below `rule`. |

Slate green, derived:

```
ink #e8e6e1   paper #151413   accent #7fb3a8
muted #9b958c  rule #33312e   wash #1e1d1b
```

Deep navy, derived:

```
ink #e6e8ec   paper #121417   accent #86b0d8
muted #939aa4  rule #2e3236   wash #1c1e21
```

Burnt ochre, derived:

```
ink #ece7e1   paper #17130f   accent #d99a72
muted #a0948a  rule #35302a   wash #211c17
```

**Set `theme: light` only on purpose.** The argument for it is that a document should look identical to everyone who receives it, which matters when two people compare screens in a meeting. The argument against is that it glares at every reader whose machine is dark. Both are real. `both` is the default.

Print always uses the light set. `brand/page.html` forces it inside `@media print`, so nobody prints a black page by accident.

## Type

Two stacks and a mono, and the defaults are good.

```json
"serif": ["Libertinus Serif", "Georgia", "serif"],
"sans":  ["Libertinus Serif", "Georgia", "serif"],
"mono":  ["DejaVu Sans Mono", "ui-monospace", "monospace"]
```

**Libertinus Serif and DejaVu Sans Mono ship inside typst**, so the typst path renders identically on a machine with nothing installed and produces no compile warnings. Georgia is the browser fallback and it is on effectively every machine, so the HTML path lands somewhere sensible too.

**`sans` is deliberately the same family as `serif`.** The label role in both templates is carried by capitals and letter-spacing, not by a second typeface. One family set well reads more like a firm than two families set adequately, and it removes the most common way a document goes wrong.

If the user owns a typeface, put it first and keep the list short:

```json
"serif": ["Sackville Text", "Georgia", "serif"]
```

Two rules. A family in a typst list that is not installed produces a compile warning and is skipped, so the fallback has to be real. And the HTML path cannot load a font from anywhere, by rule, so a typeface the reader does not have is a typeface the reader does not see. Embedding one as a `data:` URI is possible and usually a licence breach, which is why `brand/page.md` does not document it.

Nothing here is a decision about a logo typeface. That is an image and it lives in `brand/`.

## Two worked kits

### A two-person operations advisory, food and drink manufacturers

They had nothing. Owned no colour, no mark, no typeface. The interview took three minutes.

Slate green as shipped, because their clients are factories and everything they send has a measure table in it. Wordmark `MARLEY ROW`, line `Operations advisory`. No logo. Page `a4`. Register `plain`, because the buyer is usually the owner and signs the cheque without forwarding anything.

```json
"practice": { "name": "Marley Row Ltd", "wordmark": "MARLEY ROW",
              "line": "Operations advisory", "author": "<name>",
              "logo": null, "logo_height": "9mm" },
"theme": "both", "page": { "paper": "a4" }, "register": "plain",
"confidentiality": "Commercial in confidence"
```

What made it work: they stopped at three minutes. The kit has been unchanged for two years and their fourth document looks like their first.

### An independent coach, partner-track lawyers at mid-size firms

Owned a website with a hero colour of `#2f6fb8`, which failed at 3.1:1 against white. Darkened to `#1d4f8c`, which passes at 6.8:1 and is still recognisably the same blue. They agreed inside ten seconds because it was still theirs.

Deep navy supporting roles, `us-letter`, register `formal`, because everything they write gets forwarded to a managing partner they have never met. Logo: they owned an SVG and used it, which meant the HTML path needed it as a `data:` URI.

```json
"palette": { "light": { "ink": "#14161a", "paper": "#ffffff", "accent": "#1d4f8c",
                        "muted": "#666d78", "rule": "#d8dce1", "wash": "#f2f4f7" } }
```

What made it work: they took the colour they already had rather than choosing a new one. A rebrand nobody asked for is the most expensive possible outcome of a four-minute interview.
