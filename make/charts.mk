getscoredir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

# Generate a rule to build a single song score.
#
# Args:
#  1 - Path below SRCDIR to the song.
#  2 - Basename of the song to build (e.g. leadsheet-chart to make
#      leadsheet-chart.pdf from leadsheet-chart.ly)
#  3 - Main .ly file to build
#  4 - List of dependency base names
define build_score_rule =
  $${BUILDDIR}/$(1)/$(2).pdf: \
      $${SRCDIR}/$(1)/$(3) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4)) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk charts.mk) \
      $$(addprefix $${ROOTDIR}/,Makefile) | $${BUILDDIR}/$(1)
	lilypond -I $${SRCDIR} --pdf -o $$(basename $$@) $$<

  TARGETS += $${BUILDDIR}/$(1)/$(2).pdf

  $${INSTALLDIR}/songs/$(2).pdf: \
      $${BUILDDIR}/$(1)/$(2).pdf
	$${INSTALL} -D $$< $$@

  INSTALL_TARGETS += $${INSTALLDIR}/songs/$(2).pdf
endef
