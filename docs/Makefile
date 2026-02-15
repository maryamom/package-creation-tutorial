# Minimal Makefile for Sphinx documentation (Windows: use sphinx-build directly)
# On Windows run: sphinx-build -b html . _build/html

SPHINXOPTS    ?=
SPHINXBUILD   ?= sphinx-build
SOURCEDIR     = .
BUILDDIR      = _build

html:
	$(SPHINXBUILD) -b html $(SOURCEDIR) $(BUILDDIR)/html $(SPHINXOPTS)

clean:
	rm -rf $(BUILDDIR)

.PHONY: html clean
