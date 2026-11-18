# Original CV backup

This is the archived version. The maintained public/private CV is in [`../cv-v2/`](../cv-v2/README.md). Use `make cv` from the repository root for the maintained version; the instructions below apply only to this original backup.

The LaTeX source is the editable master. The supplied Pages document and PDF are retained unchanged as local originals.

## Build

From the repository root:

```sh
make cv-legacy
```

This runs pdfLaTeX through `latexmk`, runs Biber when needed, and writes the reviewable PDF to `output/pdf/marcelo-guzman-cv.pdf`. It requires a TeX distribution with `latexmk`, `pdflatex`, and `biber`; these were already installed on this Mac. No shell escape or network access is used during the build.

To build directly from the CV folder:

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error -outdir=build cv.tex
```

`make cv-legacy-clean` removes this backup's temporary LaTeX build files, keeping its final PDF.

The initial six-page build was rendered and visually reviewed page by page. It compiled without LaTeX/Biber warnings, preserved the original CV text apart from the documented bibliography repair, and passed a separate seven-page growth check with an added entry and section.

## Where to edit

| Information | File |
| --- | --- |
| Repeated name and email | `cv.tex` |
| Profile and affiliation | `sections/profile.tex` |
| Research positions | `sections/experience.tex` |
| Degrees and awards | `sections/education-awards.tex` |
| Teaching and mentoring | `sections/teaching.tex` |
| Publication metadata | `publications.bib` |
| Publication order and group headings | `sections/publications.tex` |
| Talks and posters | `sections/presentations.tex` |
| Service and referees | `sections/service-references.tex` |
| Fonts, spacing, columns, and bibliography formatting | `cvstyle.sty` |

## Add an entry

Add another `\cvdatedentry{year or range}{description}` for a position or degree. Use `\cvtalk{event, place, year}{title}` for a presentation. Ordinary text wraps automatically. Each dated entry or talk stays together, with page breaks possible between entries.

For a publication, add a record with a stable citation key to `publications.bib`, set `keywords` to `submitted` or `published`, and add the key in the desired position in the `\nocite{...}` list in `sections/publications.tex`. Numbers and links are generated automatically. Your name is bolded; `author+an = {1=equal; 2=equal}` adds equal-contribution stars to the indicated authors.

Use `\cvsection{Heading}` for a new section. Do not insert empty paragraphs, repeated spaces, or page-specific spacing to push material around. Check the PDF after a substantial addition; the page count may grow naturally.

## Scope of this conversion

This is a conversion of the supplied CV, not a claim that every career detail or manuscript status has been updated to the build date. All experience, education, funding, teaching, presentation, service, and referee entries were retained. See [the content review](CONTENT-REVIEW.md) for applied citation repairs and items requiring a separate editorial decision.

The homepage is not changed by `make cv-legacy`. The original PDF remains at `output/pdf/marcelo-guzman-cv.pdf` as a backup; use the maintained public version for future website links. Sources and the backup PDF remain tracked, while `cv/build/` is ignored.
