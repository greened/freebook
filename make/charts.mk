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

# Generate rules to build charts and include them in books.
#
# Args:
#  1 - Path below SRCDIR to the song
#  2 - Main chart source
#  3 - Name of the chart
#  4 - Keys for which to produce transposed charts (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  5 - Dependencies for producing a standalone chart
#  6 - List of inputs that define variables to use when including the score in books
#  7 - List of inputs that define the score to include in books
#  8 - List of dependencies when including in a book
#  9 - List of variable names containing charts to inlucde in each book
#
define build_chart_in_books_rules =
  # Rules to create standalone charts
  SCOREDIR := $(1)
  SCORE := $(2)
  CHARTNAME := $(3)
  KEYS := $(4)
  CHART_DEPS := $(5)
  VAR_INCS := $(6)
  SCORE_INCS := $(7)
  SCORE_DEPS := $(8)
  BOOKS := $(9)

  $$(eval $$(call build_init_rule,$${SCOREDIR}))

  $$(foreach key,$${KEYS},$$(eval $$(call build_transposed_score_rule,$${SCOREDIR},$${CHARTNAME},$${SRCDIR}/$${SCOREDIR}/templates/leadsheet-chart.ly.jinja,$${key},$${CHART_DEPS})))

  $$(foreach key,$${KEYS},$$(eval $$(call build_transposed_score_rule,$${SCOREDIR},$${CHARTNAME}-noinst,$${SRCDIR}/$${SCOREDIR}/templates/leadsheet-chart-noinst.ly.jinja,$${key},$${CHART_DEPS})))

  # Rules to include the chart in books.
  $$(foreach key,$${KEYS},$$(eval $$(call build_transposed_varincs_rule,$${SCOREDIR}/$${SCORE},$${key},$$(addprefix $${SRCDIR}/$${SCOREDIR}/,$${VAR_INCS}))))
  $$(foreach key,$${KEYS},$$(eval $$(call build_transposed_scoreincs_rule,$${SCOREDIR}/$${SCORE},$${key},$$(addprefix $${SCOREDIR}/,$${SCORE_INCS}))))

  # Define variables to hold book dependencies
  SCOREDEPS_NAME := $$(call scoredepsname,$${SCOREDIR}/$${SCORE})
  $$(eval $${SCOREDEPS_NAME} := $$(addprefix $${SCOREDIR}/,$${SCORE_DEPS}))

  # Add chart to books
  $$(foreach bookvar,$${BOOKS},$$(eval $${bookvar} := $${$${bookvar}} $${SRCDIR}/$${SCOREDIR}/$${SCORE}) $$(info $${CHARTNAME} $${bookvar} = $${$${bookvar}}))
endef
