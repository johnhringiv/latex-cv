IMAGE   := cv-builder
# "Last updated" date = git commit date of the CV source (empty if not a git
# checkout, in which case main.tex falls back to \today).
CV_UPDATED := $(shell TZ=America/New_York git log -1 --date=format-local:'%B %-d, %Y' --format=%cd -- src/main.tex 2>/dev/null)
# Run as the host user (with a writable HOME) so build/ isn't owned by root.
DOCKER  := docker run --rm -u "$(shell id -u):$(shell id -g)" -e HOME=/tmp -e CV_UPDATED="$(CV_UPDATED)" -v "$(CURDIR):/cv" -w /cv $(IMAGE)

.PHONY: build image clean shell

## Build the CV (output: build/main.pdf)
build: image
	$(DOCKER) latexmk -pdf src/main.tex

## Build the Docker image
image:
	docker build -t $(IMAGE) .

## Remove build artifacts
clean:
	rm -rf build

## Open an interactive shell in the build container
shell: image
	docker run --rm -it -v "$(CURDIR):/cv" -w /cv $(IMAGE) bash
