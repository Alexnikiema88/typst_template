# FEIF Template in Typst

Typst port of the LaTeX template `templates/feif` (Faculty of Electrical
Engineering and Computer Science, Coburg University of Applied Sciences). Page
layout, fonts, spacing, headers and footers, title pages and lists match the
LaTeX original (measured; deviations are mostly below 0.2 mm).

One template covers all four variants:

| `sprache` | `praxisbericht` | Result                                          |
|-----------|-----------------|-------------------------------------------------|
| `"de"`    | `false`         | German thesis (seminar, bachelor, master)       |
| `"en"`    | `false`         | English thesis                                  |
| `"de"`    | `true`          | German internship report                        |
| `"en"`    | `true`          | English internship report                       |

## Build

Requires Typst 0.14 or newer (tested with 0.15.1). The fonts are in the
`fonts/` folder and are included with `--font-path`:

```sh
typst compile --font-path fonts main.typ
typst watch   --font-path fonts main.typ   # recompile on every change
```

In VS Code (Tinymist), set `"tinymist.fontPaths": ["fonts"]`.

## Structure

```
main.typ              entry point: thesis metadata, chapters
template/feif.typ     the template (equivalent of feif.cls)
template/alphadin.csl citation style (alphadin-like labels, e.g. [AG03])
template/assets/      logos and declaration of honor (PDF)
secs/                 chapters (A0abstract … D0appendix, structure.typ)
lists/                acronyms, glossary, symbols
figs/                 all figures and images (SVG, PNG, JPG)
codes/ tabs/          code listings, tables
common/bibliography.bib   bibliography
```

## Usage (LaTeX equivalents)

| LaTeX                          | Typst                                           |
|--------------------------------|-------------------------------------------------|
| `\section{…}` / `\subsection`  | `= …` / `== …` / `=== …`                         |
| `\label{x}` / `\ref{x}`        | `<x>` / `@x`                                     |
| `\cite{key}`                   | `@key` or `#cite(<key>)`                         |
| `\ac{GPU}`, `\acp`, `\acs`, `\acl`, `\acf`, `\Ac` | `#ac("GPU")`, `#acp`, `#acs`, `#acl`, `#acf`, `#Ac` |
| `\gls{x}`, `\Gls`, `\glspl`    | `#gls("x")`, `#Gls`, `#glspl`                    |
| `\caption[short]{long}`        | `caption: beschriftung(kurz: […])[long]`         |
| `figure` / `table` (float)     | `#figure(image(…), caption: […])`                |
| `lstlisting`                   | `#figure(raw(block: true, lang: "python", …), caption: […])` |

Acronyms, glossary and symbols are maintained in `lists/`. The list of acronyms
and the glossary only show entries that are used in the text. The bibliography
only appears if something is cited.

## Known differences from the LaTeX original

- **Line breaking:** Typst uses its own paragraph-breaking algorithm. Spacing
  and baselines match, but line endings may differ.
- **Floats:** Typst places floats at the top of the page. LaTeX also places
  them at the bottom or on separate, vertically centered float pages, so some
  figures may end up on a different page.
- **Citation labels with four or more authors:** Typst (Hayagriva) produces
  `[Mey+12]` instead of `[MKSS12]`.
- **`\layout` page:** The page showing the page-layout dimensions from the
  example is omitted.
- **Equation spacing:** In TeX, the space above a display equation depends on
  the length of the preceding line. Typst always uses the value for short lines.
- **Typos kept from the original:** "Abgabe des Arbeit:", "Dankesagung" and
  "Intership Period" appear like this in the original and were kept on purpose.
- **SVG graphics:** Page-sized SVG files were cropped to their drawing area, as
  the LaTeX `svg` package does.
