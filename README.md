# sergerey.org

Source for my personal website, https://sergerey.org, and for my CV. It is a
[Quarto](https://quarto.org) website. The CV lives in `_cv/`: it builds
`rey_cv.pdf`, and its section files are the content of the Publications,
Talks, Teaching, Grants and CV pages. So the CV is the single place to add
publications, talks, grants and teaching.

## Files you edit

Each section of the CV is its own Markdown file in `_cv/`:

| File                    | Section                                      | Website page   |
|-------------------------|----------------------------------------------|----------------|
| `_cv/appointments.md`   | Education, honors, appointments, editorial   | CV             |
| `_cv/pubs.md`           | Publications (books, articles, reports, ...) | Publications   |
| `_cv/presentations.md`  | Presentations                                | Talks          |
| `_cv/grants.md`         | Grants                                       | Grants         |
| `_cv/teaching.md`       | Teaching                                     | Teaching       |
| `_cv/service.md`        | Service                                      | CV             |

New entries go at the top of their section, e.g. in `_cv/pubs.md`:

```markdown
1. 2026 Deng, J., S. Ma, S.J. Rey, G. Hu, "Title", *Journal*,
   doi: [10.xxxx/yyyy](https://doi.org/10.xxxx/yyyy).
```

Keep the heading levels: `###` for a section, `####` for its subsections.
The website pages rely on them.

The home page bio is in `index.qmd`. `_cv/newhead.tex` and
`_cv/newfooter.tex` wrap the LaTeX for the PDF; they rarely change.

## Pages

| Page         | Source             | Content                                   |
|--------------|--------------------|-------------------------------------------|
| Home         | `index.qmd`        | Bio, plus the latest articles from the CV |
| Publications | `publications.qmd` | `_cv/pubs.md`                             |
| Talks        | `talks.qmd`        | `_cv/presentations.md`                    |
| Teaching     | `teaching.qmd`     | `_cv/teaching.md`                         |
| Grants       | `grants.qmd`       | `_cv/grants.md`                           |
| CV           | `cv.qmd`           | `_cv/full.md`, plus a link to the PDF     |

The pages pull the section files in with `{{< include _cv/... >}}`. Quarto
ignores `_`-prefixed directories, so the files in `_cv/` are not rendered as
pages of their own. Two Lua filters adapt them:

- `filters/cv-section.lua` drops a section's own `###` heading (the page title
  replaces it) and promotes `####` subsections to `##`.
- `filters/cv-latest.lua` replaces a `::: {.cv-latest section="..." n=3}` div
  on the home page with the first `n` items of that CV section.

## Building

Requires [pixi](https://pixi.sh), which supplies Quarto and tectonic.

```sh
pixi run preview     # build the CV and serve a live-reloading preview
pixi run render      # build the CV and render the site into docs/
pixi run publish     # build the CV, render, and push to gh-pages (live site)
pixi run build-cv    # just the CV: _cv/full.md and _cv/rey_cv.pdf
```

`build-cv` (`scripts/build-cv.sh`) runs before every render, preview or
publish. It runs `make` in `_cv/` to concatenate the section files into
`full.md` and build `rey_cv.pdf`, then copies the PDF to `files/rey_cv.pdf`.
It uses a system `pandoc` and `pdflatex` if present, else Quarto's pandoc
and tectonic. Generated files in `_cv/` are gitignored.

The Makefile also works on its own:

```sh
make -C _cv          # rey_cv.pdf (also builds full.md)
make -C _cv doc      # rey_cv.docx
make -C _cv clean
make -C _cv PANDOC="quarto pandoc" PDFLATEX=tectonic LATEXFLAGS=
```

`quarto preview` does not watch `_cv/`. After editing a CV file, run
`pixi run build-cv` and then touch the affected `.qmd` page, or restart the
preview.

## Publishing

GitHub Pages serves the `gh-pages` branch of `sjsrey/sjsrey.github.io`, with
the custom domain from `CNAME`. `pixi run publish` renders the site and
pushes the output to that branch; Quarto copies `CNAME` into the output.
`docs/` is only local render output and is gitignored.

Publishing deploys the working tree as it is, so commit the source as well
(to `origin` and `forgejo`).

## History

The CV used to be a separate repo (`sjsrey/cv`). Its history was merged into
this one at commit `76becc8`. `git log -- _cv/pubs.md` shows changes since
that merge; for earlier ones, use the file's old path on the merged branch,
e.g. `git log 76becc8^2 -- pubs.md`.

This repo started as an [academicpages](https://academicpages.github.io)
Jekyll site. The Jekyll files (`_config.yml`, `_layouts/`, `_includes/`,
`_sass/`, `_pages/`, `_publications/`, `_talks/`, `Gemfile`, `Makefile`,
`Dockerfile`, `markdown_generator/`, `talkmap*`, and similar) are no longer
used by the Quarto build and can be removed.
