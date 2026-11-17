# Conversion scope and content review

Converted on 17 November 2026 from the supplied `cv-2026.pages` and `cv-2026.pdf`. The PDF metadata dates its export to 2 April 2026. The supplied files remain unchanged. This first LaTeX version preserves the source's career content and publication grouping rather than silently presenting it as a fully updated CV.

## Layout changes

- Replaced manual tabs and spacing with reusable entry commands, a single date column, consistent section spacing, and automatic page flow.
- Retained a sans-serif body, monospaced running header, strong section headings, blue links, and numbered pages.
- Retained all 7 research positions, 3 degrees, 7 funding/award entries, 12 publications, 13 invited talks, 13 contributed talks, 5 posters/short talks, 1 other meeting, teaching and mentoring records, professional service, and 5 referees.
- Standardized punctuation and closing quotation marks; preserved the substantive wording and chronology.

## Verification

- `make cv` completed successfully using pdfLaTeX, latexmk, and Biber and produced a six-page PDF.
- The final LaTeX and Biber logs contain no warnings, undefined references, or overfull/underfull boxes.
- All six rendered pages were visually reviewed for spacing, clipping, page breaks, bibliography numbering, and links.
- After normalizing running headers, whitespace, accents, and punctuation, the extracted body text matches the original PDF except for the documented `Zobarzo` to `Sobarzo` correction.
- All 12 publication titles and continuous numbering were checked. The PDF contains links to all 9 distinct DOI records and all 3 distinct arXiv records, and no `apple.com` publication link.
- A separate temporary copy was built with an inserted research entry and an extra section containing 12 synthetic paragraphs. It reflowed to seven pages without warnings or text outside page bounds. Synthetic test content is excluded from the delivered source and PDF.

## Applied bibliographic repairs

- Replaced the erroneous `apple.com` link for Risso, Soto, and Guzmán's 2018 paper with [its verified DOI](https://doi.org/10.1103/PhysRevE.98.022901).
- Replaced the PRX and PRL accepted-manuscript links with their verified DOI links.
- Corrected `JC Zobarzo` to `JC Sobarzo`, as shown in [the publisher's author list](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.100.032902).
- Preserved the equal-contribution markers from the supplied CV. The PRX paper's equal-contribution statement was also checked on the publisher page. No new contribution claims were added.
- Bibliographic records use verified full names internally and consistently print initials. Author accents follow the verified records.

## Decisions for a later content update

- The first-page role remains `Postdoctoral Fellow`, while the research experience lists a QBio Junior Research Chair from 2025. Choose the preferred current title for the header/profile.
- The CV retains `marcelo.guzman@phys.ens.fr`; the homepage uses `marcelo.guzman@phys.ens.psl.eu`. Confirm which public address to use consistently; neither alias is assumed invalid.
- `Submitted` and `Published` reproduce the source grouping. Check the current journal status of all three entries in `Submitted` before publishing this as an updated CV. Earlier Google Scholar inspection showed a 2026 PNAS entry for the Restricted Kirchhoff Machine; this conversion does not change that status without a verified publisher record.
- Mentoring still includes an open-ended `2023-` record at UPenn; confirm its end date if appropriate.
- The source has `Michigan, IL`, `Anaheim, LA`, `Kirchoff` in a talk title, and `Statistica Physics` in a school name. These are retained for review rather than guessing corrections.
- Funding amounts and currencies, talk classifications, and referee contact details have been preserved, not independently reverified.

## Bibliography verification sources

The titles, author lists, years, arXiv IDs, and DOI targets used by the bibliography were checked against these primary records. Journal volume/page fields absent from the original CV were not added merely to fill out records.

| Key | Primary record |
| --- | --- |
| `chatterjee2025memory` | <https://arxiv.org/abs/2512.03799> |
| `guzman2025kirchhoff` | <https://arxiv.org/abs/2509.15842> |
| `dillavou2025imperfection` | <https://arxiv.org/abs/2505.22887> |
| `guzman2025imprints` | <https://journals.aps.org/prx/abstract/10.1103/f2hb-c9s1> |
| `stern2025networks` | <https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.134.147402> |
| `guzman2024model` | <https://www.pnas.org/doi/10.1073/pnas.2305287121> |
| `guo2023nonorientable` | <https://www.nature.com/articles/s41586-023-06022-7> |
| `guzman2022geometry` | <https://doi.org/10.21468/SciPostPhys.12.1.038> and the publisher-hosted submission at <https://scipost.org/preprints/scipost_202106_00037v2/> |
| `castillo2019hyperuniform` | <https://journals.aps.org/pre/abstract/10.1103/PhysRevE.100.032902> |
| `guzman2019rheology` | <https://journals.aps.org/pre/abstract/10.1103/PhysRevE.99.012613> |
| `risso2018effective` | <https://journals.aps.org/pre/abstract/10.1103/PhysRevE.98.022901> |
| `guzman2018critical` | <https://journals.aps.org/pre/abstract/10.1103/PhysRevE.97.012907> |

The SciPost article landing page was access-restricted during this review. Its title and authors were checked against the publisher-hosted submission, and its DOI/year against an indexed citation in a publisher-hosted source. No claim is made that the final SciPost landing page was accessible.
