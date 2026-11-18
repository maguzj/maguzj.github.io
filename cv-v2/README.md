# CV version 2: public and private outputs

This is a separate design and content revision. The original `cv/` source tree, original compiled CV, Pages file, and supplied PDF are preserved unchanged.

## Build

From the repository root:

```sh
make cv-v2-public
make cv-v2-private
```

`make cv-v2` builds both.

- Public PDF: `output/pdf/marcelo-guzman-cv-v2-public.pdf`.
- Private PDF: `cv-v2/private/marcelo-guzman-cv-v2-private.pdf`.

The public and private versions use the same `document.tex`, `cvstyle.sty`, section files, and bibliography. The only differences are controlled by `\ifcvprivate`; there are no two separately maintained copies of the main content.

The private folder contains the extra source files for tutoring, personal details, and referees. It and its compiled PDF are excluded from Git. Building the private version requires these local files. They must be transferred separately if working on another computer.

## Where to edit

- `sections/profile.tex`: name presentation, current title, short biography, and profile links.
- `sections/experience.tex`: research positions and the QBio description.
- `sections/education-awards.tex`: degrees and awards.
- `sections/teaching.tex`: teaching, mentoring, and training shared by both outputs.
- `publications.bib`: publication metadata and `published`, `accepted`, or `preprint` keywords.
- `sections/publications.tex`: display order and section headings.
- `sections/presentations.tex`: dated talks and posters.
- `sections/service.tex`: professional service.
- `private/`: the additional information shown only in the full private PDF.
- `cvstyle.sty`: fonts, spacing, date column, and bibliography rendering.

Add a dated entry with `\cvdatedentry{dates}{content}`, or a talk with `\cvtalk{year}{event and location}{title}`. The year is no longer repeated at the end of the event description. Entry lengths and page breaks are handled by the template.

## Public/private scope

The public output omits the full referee list and contact details, tutoring paragraph, citizenship, language list, and full legal-name block. It retains all research positions, degrees, awards, teaching records, papers, presentations, and professional service. The private output restores the omitted material. Both use the neutral description of the Agrégation.

The new private files are Git-ignored; `git add .` must not include them. This does not change the visibility of the preserved original `cv/` sources: that older tracked backup still contains the original full references. No version is pushed or linked from the homepage as part of this revision.

See [CHANGES.md](CHANGES.md) for verified publication updates, sources, and remaining factual questions. Build products live under `build/` and are ignored. The original `make cv` target still builds the original CV.
