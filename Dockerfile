# Slim TeX Live image with only the packages this CV needs.
# Used by both the local `make build` and the GitHub Actions release workflow,
# so the build environment is identical everywhere.
FROM debian:bookworm-slim

# install-tl needs perl + wget; fontconfig keeps font lookups sane.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        wget \
        perl \
        tar \
        gzip \
        fontconfig \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Pin a specific, reliable CTAN mirror. The mirror.ctan.org redirect picks a
# random mirror per request, which is flaky for automated builds. Override at
# build time with --build-arg TEXLIVE_MIRROR=<url> if this one is ever down.
ARG TEXLIVE_MIRROR=https://ftp.tu-chemnitz.de/pub/tex/systems/texlive/tlnet

# Install a minimal TeX Live (scheme-basic) unattended, no docs/sources.
RUN mkdir -p /tmp/install-tl \
    && wget -qO /tmp/install-tl-unx.tar.gz "$TEXLIVE_MIRROR/install-tl-unx.tar.gz" \
    && tar -xzf /tmp/install-tl-unx.tar.gz -C /tmp/install-tl --strip-components=1 \
    && printf '%s\n' \
        'selected_scheme scheme-basic' \
        'tlpdbopt_install_docfiles 0' \
        'tlpdbopt_install_srcfiles 0' \
        'tlpdbopt_autobackup 0' \
        > /tmp/texlive.profile \
    && /tmp/install-tl/install-tl --profile=/tmp/texlive.profile --repository "$TEXLIVE_MIRROR" \
    && rm -rf /tmp/install-tl /tmp/install-tl-unx.tar.gz /tmp/texlive.profile

# Expose the TeX Live binaries on a year-agnostic PATH.
RUN ln -s /usr/local/texlive/*/bin/* /usr/local/texbin
ENV PATH="/usr/local/texbin:${PATH}"

# Packages needed to compile src/main.tex on top of scheme-basic. tlmgr does
# not always resolve transitive deps, so moderncv's icon/tikz stack and roboto's
# font machinery are listed explicitly (verified by a clean build).
RUN tlmgr install \
        latexmk \
        moderncv \
        fontawesome6 \
        marvosym \
        academicons \
        roboto \
        fontaxes \
        mweights \
        enumitem \
        import \
        hyphenat \
        totpages \
        geometry \
        xcolor \
        hyperref \
        pgf \
        pgfopts \
        everyshi \
        etoolbox \
        fancyhdr \
        microtype \
        xkeyval

WORKDIR /cv
