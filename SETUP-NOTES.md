# Marcelo Guzmán — researcher profile

Static website for <https://maguzj.github.io/>. The current page content is in `index.html`, styles in `style.css`, section navigation in `navigation.js`, and published images and animation in `assets/`. No build or dependencies are required.

## Edit and preview locally

Edit these files in a text editor. From the repository root, run:

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Open <http://127.0.0.1:8000/> and refresh after saving changes. Stop the server with Ctrl+C.

## Publish from this checkout

This folder is the Git checkout for `https://github.com/maguzj/maguzj.github.io.git`. The current page is served from the repository root.

After reviewing and previewing changes, publish from the checkout:

```sh
git add index.html style.css navigation.js assets/
git commit -m "Update researcher profile"
git push
```

GitHub Pages publishes from the branch and folder selected in the repository's Pages settings. The intended configuration is `main` and `/(root)`.

## Content sources and remaining work

- Current role and background: [QBio profile](https://qbio.ens.psl.eu/en/people/marcelo-guzman).
- Research directions: [QBio interview](https://qbio.ens.psl.eu/en/newsroom/marcelo-guzman-junior-research-chair-fellow-qbio).
- Professional email: [LPENS directory entry](https://www.lpens.ens.psl.eu/laboratory/directory/?id=1988&lang=en).
- Selected publications are maintained in `index.html`, with thumbnails in `assets/`. The page also links to [Google Scholar](https://scholar.google.com/citations?user=ktPeQ3MAAAAJ&hl=en).
- The maintained public/private CV is in `cv-v2/`; `make cv` builds both. See [the current editing guide](cv-v2/README.md). The homepage does not yet link to the public PDF.

Role, research directions, and email were checked on 17 November 2026. No claims of completed results were inferred from the research plans in the interview.
