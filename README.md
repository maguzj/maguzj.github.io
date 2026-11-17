# Marcelo Guzmán — researcher profile

Website: <https://maguzj.github.io/>. The homepage is the static `index.html` file.

## Website preview

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open <http://127.0.0.1:8000/> and refresh after saving edits. Stop the server with Ctrl+C.

## LaTeX CV

```sh
make cv
```

The PDF is written to `output/pdf/marcelo-guzman-cv.pdf`. Edit the content under `cv/sections/` and publication records in `cv/publications.bib`. Formatting lives in `cv/cvstyle.sty`.

See [the CV maintenance guide](cv/README.md) for adding entries, building, and cleaning, and [the content review](cv/CONTENT-REVIEW.md) for citation repairs and items to update before publishing the CV as current.

The supplied Pages document and PDF remain unchanged as local originals and are excluded from Git. The LaTeX sources and generated review PDF are tracked; temporary build files are ignored. Building the CV does not change the homepage or publish the PDF. Add a CV link to the homepage once its content has been reviewed.

## Publish changes

Review the diff and preview the affected files, then commit and push the intended changes from this repository. GitHub Pages publishes the selected branch automatically. The current configuration uses `main` and `/(root)`.
