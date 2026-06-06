# Makefile for LaTeX CV compilation

DOCKER_IMAGE = oaklight/texlive:alpine-science-cn
DOCKER_PLATFORM ?= linux/amd64

SOURCE = resume.tex
PDF = resume.pdf

TEXLIVE_CACHE_VOLUME = latex-texlive-cache
LUAOTFLOAD_CACHE_VOLUME = latex-luaotfload-cache

DOCKER_RUN = docker run --rm \
	--platform $(DOCKER_PLATFORM) \
	-v $(CURDIR):/workspace \
	-v $(TEXLIVE_CACHE_VOLUME):/root/.texlive2023/texmf-var \
	-v $(LUAOTFLOAD_CACHE_VOLUME):/var/lib/texmf/luatex-cache \
	-w /workspace $(DOCKER_IMAGE)

.PHONY: all build build-bib clean clean-aux clean-cache fmt watch help

all: build

build:
	@echo "Building CV..."
	$(DOCKER_RUN) pdflatex $(SOURCE)
	$(DOCKER_RUN) pdflatex $(SOURCE)
	@echo "CV built successfully: $(PDF)"

build-bib:
	@echo "Building CV with BibTeX..."
	$(DOCKER_RUN) pdflatex $(SOURCE)
	$(DOCKER_RUN) bibtex main
	$(DOCKER_RUN) pdflatex $(SOURCE)
	$(DOCKER_RUN) pdflatex $(SOURCE)
	@echo "CV built successfully: $(PDF)"

clean:
	@echo "Cleaning generated files..."
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.synctex.gz *.fdb_latexmk *.fls
	rm -f $(PDF)
	@echo "Removing font cache volumes..."
	-docker volume rm $(TEXLIVE_CACHE_VOLUME) $(LUAOTFLOAD_CACHE_VOLUME) 2>/dev/null || true
	@echo "Clean completed."

clean-aux:
	@echo "Cleaning auxiliary files..."
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.synctex.gz *.fdb_latexmk *.fls
	@echo "Auxiliary files cleaned."

clean-cache:
	@echo "Removing font cache volumes..."
	-docker volume rm $(TEXLIVE_CACHE_VOLUME) $(LUAOTFLOAD_CACHE_VOLUME) 2>/dev/null || true
	@echo "Font cache volumes removed."

fmt:
	@echo "Formatting LaTeX files..."
	$(DOCKER_RUN) sh -c "if command -v latexindent >/dev/null 2>&1; then \
		latexindent -w $(SOURCE); \
		latexindent -w structure.tex; \
		find sections/ -name '*.tex' -exec latexindent -w {} \;; \
		echo 'Formatting completed.'; \
	else \
		echo 'latexindent not available in container, skipping formatting.'; \
	fi"

watch:
	@echo "Watching for changes... (Press Ctrl+C to stop)"
	@while true; do \
		inotifywait -e modify $(SOURCE) structure.tex sections/*.tex 2>/dev/null && \
		make build; \
	done

help:
	@echo "Available targets:"
	@echo "  build       - Build the CV PDF"
	@echo "  build-bib   - Build the CV PDF with BibTeX publications"
	@echo "  clean       - Remove generated files including PDF and font cache"
	@echo "  clean-aux   - Remove auxiliary files only, keeping PDF and font cache"
	@echo "  clean-cache - Remove font cache volumes only"
	@echo "  fmt         - Format LaTeX source files"
	@echo "  watch       - Watch for file changes and rebuild automatically"
	@echo "  help        - Show this help message"
