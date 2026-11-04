# My cv

This is the repository for my cv. It produces two things:

- `rey_cv.pdf`, the full CV as a PDF (LaTeX)
- the CV and Publications pages of my website, which is a Quarto site in
  `~/projects/dev-sjsrey-github.io` (published to `sjsrey/sjsrey.github.io`)

## Files you edit

Each section of the CV is its own Markdown file:

| File                | Section                                      |
|---------------------|----------------------------------------------|
| `appointments.md`   | Education, honors, appointments, editorial   |
| `pubs.md`           | Publications (books, articles, reports, ...) |
| `presentations.md`  | Presentations                                |
| `grants.md`         | Grants                                       |
| `teaching.md`       | Teaching                                     |
| `service.md`        | Service                                      |

New entries go at the top of their section, e.g. in `pubs.md`:

```markdown
1. 2026 Deng, J., S. Ma, S.J. Rey, G. Hu, "Title", *Journal*,
   doi: [10.xxxx/yyyy](https://doi.org/10.xxxx/yyyy).
```

`head.qmd`, `pubhead_qmd`, `newhead.tex` and `newfooter.tex` are the page and
LaTeX wrappers; they rarely change.

## Generated files (do not edit by hand)

These are overwritten on every build:
`full.md`, `rey_cv.tex`, `rey_cv.pdf`, `cv.qmd`, `publications.qmd`, `pubs.qmd`.

## Building

```sh
make latex
```

Requires `pandoc` and `pdflatex` on the PATH. Quarto bundles pandoc, so if
pandoc isn't installed separately:

```sh
PATH="$HOME/opt/quarto-1.8.25/bin/tools/x86_64:$PATH" make latex
```

`make latex` does the following:

1. Concatenates the section files into `full.md`.
2. **PDF:** `pandoc` converts `full.md` to LaTeX (sections unnumbered), which
   is wrapped with `newhead.tex`/`newfooter.tex` into `rey_cv.tex` and compiled
   with `pdflatex` to `rey_cv.pdf`.
3. **Website pages:** builds `cv.qmd` (`head.qmd` + `full.md`) and `pubs.qmd`
   (`pubhead_qmd` + `pubs.md`, with `####` headings turned into `##`).
4. Copies `cv.qmd`, `pubs.qmd` (as `publications.qmd`) and `rey_cv.pdf`
   (into `files/`) to `~/projects/dev-sjsrey-github.io`.

Always run `make latex` explicitly. A bare `make` runs the first target in the
Makefile (`blogold`), which is legacy.

## Publishing the website

The website repo is a Quarto project (`_quarto.yml`, output in `docs/`):

```sh
cd ~/projects/dev-sjsrey-github.io
quarto render        # ~/opt/quarto-1.8.25/bin/quarto if not on PATH
git add -A && git commit -m "update cv"
git push origin quarto && git push forgejo quarto
quarto publish gh-pages --no-prompt
```

Committing and pushing the `quarto` branch only saves the source. The live
site (https://sergerey.org) is served by GitHub Pages from the `gh-pages`
branch, and `quarto publish gh-pages` is the step that renders and pushes to
it. Deploys take a few minutes to appear.

Push this repo too: `git push origin master && git push forgejo master`
(`forgejo` is the default upstream for both repos).

## Legacy

The other Makefile targets (`blog`, `blogold`, `plain_html`, `latex_linux`,
`doc`, `upload`, and the Pelican targets) are from earlier website setups
(Hugo, Jekyll, Pelican, an ssh-hosted sergerey.org). Likewise `cv.md`, `b_*.md`,
`*.head`, `rey.tex` and `head_linux.tex`. They are not part of the current
workflow.
