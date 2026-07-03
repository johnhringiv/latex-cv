# CV

LaTeX source for John H. Ring IV's curriculum vitae, built with
[`moderncv`](https://ctan.org/pkg/moderncv). Builds locally in a slim Docker image and
publishes the compiled PDF automatically on every push to `main`.

**[⬇ Download the latest CV (PDF)](../../releases/download/latest/John_Ring_CV.pdf)** — rebuilt automatically on every push to `main`.

## Layout

```
src/main.tex          # the CV
src/publications.bib   # bibliography (currently unused — see note below)
Dockerfile             # slim TeX Live image (only the packages this CV needs)
Makefile               # build convenience targets
.latexmkrc             # latexmk config (pdflatex, output -> build/)
.github/workflows/     # CI that publishes the rolling "latest" release
```

## Build locally

Requires [Docker](https://docs.docker.com/get-docker/). The first build downloads and
installs TeX Live into the image (a few minutes); subsequent builds are fast.

```sh
make build      # builds the image if needed, then compiles -> build/main.pdf
```

Other targets:

```sh
make image      # build the Docker image only
make clean      # remove build/
make shell      # interactive shell inside the build container (debugging)
```

## Download the latest PDF

Every push to `main` that touches the source rebuilds and republishes the CV. Grab the
current **[`John_Ring_CV.pdf`](../../releases/download/latest/John_Ring_CV.pdf)**
directly — no need to build locally.

## Editing notes

- **Commented-out lines in `src/main.tex` are intentional.** They hold alternate
  phrasings and sections tailored to different audiences — keep them around rather than
  deleting them.
- The footer "Updated" date is derived automatically from the git commit date of
  `src/main.tex` (in US Eastern time), injected at build time via the `CV_UPDATED` env
  var (see the `Makefile` / workflow) — no manual bumping needed.
- `src/publications.bib` is currently **unused** — the publications are hard-coded as
  `\cvline` entries and the `\bibliography*` blocks are commented out. To switch back to a
  generated bibliography, uncomment those blocks; `latexmk` will then run BibTeX
  automatically with no workflow changes.
