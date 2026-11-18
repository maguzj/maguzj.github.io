# Active CV: public and private outputs

This is the approved, maintained CV for this project. Keep future edits in this directory. Its `cv-v2/` name and PDF paths are retained so existing links and commands keep working. The original `cv/` sources, original compiled CV, Pages file, and supplied PDF are preserved as backups.

## Build

From the repository root:

```sh
make cv
```

`make cv` (or just `make`) builds both. Use `make cv-public` or `make cv-private` to build one version. The older `cv-v2` target names remain compatibility aliases.

Open `public.tex` as the main document for the public version, or select `private.tex` for the private version. Shared included files belong to these entry points; `document.tex` is not compiled on its own.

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

Research topics use `\cvtopiclabel{Topics:}` followed by a `cvtopics` environment with one `\item` per topic. Use the same environment with `Topic:` for a single topic. In mentoring and teaching, `\cvcategory{...}` marks a main category and `\cvinstitution{...}` marks an institution beneath it. Keep mentorship before teaching.

See [the editing notes](EDITING-NOTES.md) for the complete introduction before/after comparison and the experience-layout changes.

## Public/private scope

The public output omits the full referee list and contact details, tutoring paragraph, citizenship, language list, and full legal-name block. It retains all research positions, degrees, awards, teaching records, papers, presentations, and professional service. The private output restores the omitted material. Both use the neutral description of the Agrégation.

The private files are Git-ignored; `git add .` must not include them. This does not change the visibility of the preserved original `cv/` sources: that older tracked backup still contains the original full references. Building these outputs does not push or link them from the homepage.

See [CHANGES.md](CHANGES.md) for verified publication updates, sources, and remaining factual questions. Build products live under `build/` and are ignored. `make cv-clean` removes them while keeping both final PDFs. The original CV is now built only with `make cv-legacy`.
