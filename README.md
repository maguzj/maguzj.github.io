# Marcelo Guzmán — researcher profile

Website: <https://maguzj.github.io/>. The homepage is the static `index.html` file.

The current design is maintained directly at the repository root. Edit page content in `index.html`, appearance in `style.css`, and section navigation in `navigation.js`. The published images and animation are in `assets/`. No build step is required.

Original artwork stays in `images/`, research source documents in `scientific references/`, and standalone animation comparisons in `previews/`.

## Website preview

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open <http://127.0.0.1:8000/> and refresh after saving edits. Stop the server with Ctrl+C.

## LaTeX CV

The approved public/private CV in `cv-v2/` is the maintained version. From the repository root:

```sh
make cv
```

This builds both versions; running `make` alone does the same. Build either separately with `make cv-public` or `make cv-private`.

| Version | Entry point | Final PDF |
| --- | --- | --- |
| Public | `cv-v2/public.tex` | `output/pdf/marcelo-guzman-cv-v2-public.pdf` |
| Private | `cv-v2/private.tex` | `cv-v2/private/marcelo-guzman-cv-v2-private.pdf` |

Edit shared content under `cv-v2/sections/`, publication records in `cv-v2/publications.bib`, and formatting in `cv-v2/cvstyle.sty`. Private additions live in `cv-v2/private/`. Both versions use the same main content, so an edit normally updates both.

The private folder, its PDF, and temporary build files are excluded from Git. Back up the private folder separately and transfer it separately when working on another computer. A fresh clone can build the public version with `make cv-public`; building both requires those private files.

See [the active CV maintenance guide](cv-v2/README.md) for editing instructions and [the revision notes](cv-v2/CHANGES.md) for verified content updates. `make cv-clean` removes the revised CV's temporary build files while keeping the final PDFs. The previous `make cv-v2`, `make cv-v2-public`, and `make cv-v2-private` commands remain available.

### Original CV backup

The original sources under `cv/` and the original `output/pdf/marcelo-guzman-cv.pdf` are preserved as a backup. They are no longer the default editing or build targets. Use `make cv-legacy` only to rebuild that version, or `make cv-legacy-clean` to clean its temporary build files. Its older tracked sources still contain the full reference list.

The supplied Pages document and PDF remain unchanged as local originals and are excluded from Git. Building a CV does not change the homepage or publish a PDF. The homepage does not yet link to a CV.

## Publish changes

Review the diff and preview the affected files, then commit and push the intended changes from this repository. GitHub Pages publishes the selected branch automatically. The current configuration uses `main` and `/(root)`.

The current page will appear at <https://maguzj.github.io/> after publishing. For website-only changes, stage `index.html`, `style.css`, `navigation.js`, and `assets/`. When publishing the folder migration, also stage deletion of the former `v2/` paths and the updated setup notes.
