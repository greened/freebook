curdir = $(abspath $(dir $(lastword $(1))))

getscoredir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

getbookdir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

varincsname = $(addsuffix _VAR_INCS,$(subst /,_,$(subst -,_,$(subst .,_,$(1)))))

scoreincsname = $(addsuffix _SCORE_INCS,$(subst /,_,$(subst -,_,$(subst .,_,$(1)))))

scoredepsname = $(addsuffix _SCORE_DEPS,$(subst /,_,$(subst -,_,$(subst .,_,$(1)))))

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

# Generate a rule to build a book of songs.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - Variable name containing the list of scores to build
#  4 - List of book dependencies
#
# In addition to passed args, each score's charts.mk should define
# variables to specify files needed to build the book.  Variable names
# are generated with calls to the dependencies functions defined above:
#
#   varincsname - Get the name of the variable to contain includes defining
#                 variables needed for the score; these are included outside
#                 each \bookpart, immediately before it
#
#   scoreincsname - Get the name of the variable to contain includes defining
#                   score elements needed inside the \bookpart portion of the
#                   score
#
#   scoredepsname - Get the name of the variable to define additional score
#                   dependencies not listed in varincsname or scoreincsname
#
# Each book's book.mk defines a variable a score's charts.mk may modify to
# include itself in the book.
define build_book_rule =
  VARINCS = $$(foreach score,$${$(3)},$${$$(call varincsname,$${score})})
  $$(info VARINCS = $${VARINCS})
  SCOREINCS = $$(foreach score,$${$(3)},$${$$(call scoreincsname,$${score})})
  $$(info SCOREINCS = $${SCOREINCS})
  SCOREDEPS = $$(foreach score,$${$(3)},$${$$(call scoredepsname,$${score})})
  $$(info SCOREDEPS = $${SCOREDEPS})

  # Rule to generate the book PDF
  $${BUILDDIR}/$(1)/$(2)/$(2).pdf: $${BUILDDIR}/$(1)/$(2)/$(2).tex | $${BUILDDIR}/$(1)
	pdflatex -interaction=nonstopmode -file-line-error -halt-on-error -output-directory $$(dir $$@) $$<

  # Rule to generate the book tex
  $${BUILDDIR}/$(1)/$(2)/$(2).tex: $${SRCDIR}/$(1)/$(2).lytex $(addprefix $${BUILDDIR}/$(1)/, $(2).ly) $$(addprefix $${SRCDIR}/$(1)/,$(2)-start.ly book.mk) $$(addprefix $${SRCDIR}/,$${$(3)} $${$${SCOREDEPS}} $${$${VARINCS}} $${$${SCOREINCS}} $(4)) $${ROOTDIR}/utils.mk $${ROOTDIR}/Makefile | $${BUILDDIR}/$(1)
	lilypond-book -I $${SRCDIR}/$(1) -I $${SRCDIR} -I $${SRCDIR}/books/common --pdf -o $$(dir $$@) $$<

  # Rule to generate the book lilypond-book input
  #
  # Generates a file with the follownig structure:
  #
  # \include <book>-start.ly
  #
  # For each score
  # \include <score var includes>
  # <score bookpark name> = \bookpart {
  #   \include <score score includes>
  # }
  #
  # \book {
  #   For each score
  #   \bookpart { \<score bookpart name> }
  # }
  $${BUILDDIR}/$(1)/$(2).ly: $${BUILDDIR}/$(1)/$(2).ly.d $$(addprefix $${SRCDIR}/$(1)/,$(2)-start.ly) $$(addprefix $${ROOTDIR}/,utils.mk Makefile) | $${BUILDDIR}/$(1)
	@echo \\\\version \"2.24.4\" > $$@
	@echo >> $$@
	@echo \\include \"$(2)-start.ly\" >> $$@
	@$$(foreach score,$${$(3)},$$(call varincsname,$${score})="$${$$(call varincsname,$${score})}"; ) \
	$$(foreach score,$${$(3)},$$(call scoreincsname,$${score})="$${$$(call scoreincsname,$${score})}"; ) \
	for score in $${$(3)}; do \
	  echo "Adding score $$$${score}"; \
	  echo >> $$@; \
	  varincs_name=$$$$(echo $$$${score}_VAR_INCS | tr '/.-' '___'); \
	  echo varincs_name = $$$${varincs_name}; \
	  eval varincs="\$$$${$$$${varincs_name}}"; \
	  echo varincs = $$$${varincs}; \
	  for varinc in $$$${varincs}; do \
	    echo \\include \"$$$${varinc}\" >> $$@; \
	  done; \
	  bookpart_name=$$$$(echo $$$${score}_BOOKPART | tr '/.-' '___'); \
	  echo $$$${bookpart_name} = \\\\bookpart { >> $$@; \
	  scoreincs_name=$$$$(echo $$$${score}_SCORE_INCS | tr '/.-' '___'); \
	  echo scoreincs_name = $$$${scoreincs_name}; \
	  eval scoreincs="\$$$${$$$${scoreincs_name}}"; \
	  echo scoreincs = $$$${scoreincs}; \
	  for scoreinc in $$$${scoreincs}; do \
	    echo '  \include' '"'$$$${scoreinc}'"' >> $$@; \
	  done; \
	  echo } >> $$@; \
	done
	@echo >> $$@
	@echo \\\\book { >> $$@
	@for score in $${$(3)}; do \
          echo >> $$@; \
	  bookpart_name=$$$$(echo $$$${score}_BOOKPART | tr '/.-' '___'); \
	  echo '  \\bookpart' { '\\'$$$${bookpart_name} } >> $$@; \
	done
	@echo } >>$$@

  $${BUILDDIR}/$(1)/$(2).ly.d: $${ROOTDIR}/utils.mk | $${BUILDDIR}/$(1)
	@echo "$$(addprefix $${SRCDIR}/,$${$${VARINCS}} $${$${SCOREINCS}})" > $$@.tmp
	if ! cmp $$@ $$@.tmp; then \
	  mv $$@.tmp $$@ ; \
	fi

  TARGETS += $${BUILDDIR}/$(1)/$(2)/$(2).pdf
endef
