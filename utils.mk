curdir = $(abspath $(dir $(lastword $(1))))

getscoredir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

getbookdir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

# Generate a rule to initialize the build area for a song.
#
# Args:
#  1 - Path below SRCDIR to the song.
define build_init_rule =
  $${BUILDDIR}/$(1):
	mkdir -p $$@
endef

# Generate a rule to build a single song score.
#
# Args:
#  1 - Path below SRCDIR to the song.
#  2 - Basename of the song to build (e.g. leadsheet-chart to make
#      leadsheet-chart.pdf from leadsheet-chart.ly)
define build_score_rule =
  $${BUILDDIR}/$(1)/$(2).pdf: $${SRCDIR}/$(1)/$(2).ly $$(addprefix $${SRCDIR}/$(1)/,$(3) charts.mk) $${ROOTDIR}/utils.mk $${ROOTDIR}/Makefile | $${BUILDDIR}/$(1)
	lilypond --pdf -o $$(basename $$@) $$<

  TARGETS += $${BUILDDIR}/$(1)/$(2).pdf
endef
