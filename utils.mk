curdir = $(abspath $(dir $(lastword $(1))))

getscore = $(lastword $(subst /, ,$(call curdir,$(1))))

define build_init_rule =
  $${BUILDDIR}/$(1):
	mkdir -p $$@
endef

define build_score_rule =
  $${BUILDDIR}/$(1)/$(2).pdf: $${SRCDIR}/songs/$(1)/$(2)-score.ly $$(addprefix $${SRCDIR}/songs/$(1)/,$(3)) | $${BUILDDIR}/$(1)
	lilypond --pdf -o $$(basename $$@) $$<

  TARGETS += $${BUILDDIR}/$(1)/$(2).pdf
endef
