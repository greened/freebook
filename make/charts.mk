getscoredir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

transposedscorename = $(addsuffix _TRANSPOSED,$(call varname,$(1)))

# Generate a rule to build a single song score.
#
# Args:
#  1 - Path below SRCDIR to the song.
#  2 - Basename of the song to build (e.g. leadsheet-chart to make
#      leadsheet-chart.pdf from leadsheet-chart.ly)
#  3 - Full path to main .ly file to build
#  4 - List of dependency base names
define build_score_rule =
  $${BUILDDIR}/$(1)/$(2).pdf: \
      $(3) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4)) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk charts.mk) \
      $$(addprefix $${ROOTDIR}/,Makefile) | $${BUILDDIR}/$(1)
	lilypond -I $${SRCDIR} -I $${SRCDIR}/$(1) -I $${BUILDDIR}/$(1) --pdf -o $$(basename $$@) $$<

  TARGETS += $${BUILDDIR}/$(1)/$(2).pdf

  $${INSTALLDIR}/songs/$(2).pdf: \
      $${BUILDDIR}/$(1)/$(2).pdf
	$${INSTALL} -D $$< $$@

  INSTALL_TARGETS += $${INSTALLDIR}/songs/$(2).pdf
endef

# Generate a rule to build a single transposed song score.
#
# Args:
#  1 - Path below SRCDIR to the song.
#  2 - Basename of the song to build (e.g. leadsheet-chart to make
#      leadsheet-chart.pdf from leadsheet-chart.ly)
#  3 - Full path to .ly.jinja file to build
#  4 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  5 - List of dependency base names
define build_transposed_score_rule =
  # Construct a variable to hold the generated staff file
  $$(eval $$(call transposedscorename,$(4)/$(2)) = $$(addsuffix .ly,$$(addprefix $${BUILDDIR}/$(1)/$(4)/,$$(subst .ly,,$$(subst .jinja,,$$(notdir $(3)))))))
  $$(call debug,$$(call transposedscorename,$(4)/$(2)) = $${$$(call transposedscorename,$(4)/$(2))})

  $(call build_score_rule,$(1),$(4)/$(2),$${$$(call transposedscorename,$(4)/$(2))},$(5))

  $${$$(call transposedscorename,$(4)/$(2))}: \
      $(3) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk charts.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) | $${BUILDDIR}/$(1)
	mkdir -p $$(dir $$@)
	./tools/renderbook.py $$< -o $$@ --mode transpose --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --key $(4)
endef
