getbookdir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

scoredepsname = $(addsuffix _SCORE_DEPS,$(call varname,$(1)))

bookscoresname = $(addsuffix _SCORES,$(call varname,$(1)))

# Generate a rule to build a book of songs.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - Variable name containing the list of scores to build
#  4 - List of book dependencies
#
# In addition to passed args, each score's chart.mk should define variables to
# specify files needed to build the book.  Variable names are generated with
# calls to the dependencies functions defined above:
#
#   scoredepsname - Get the name of the variable to define additional score
#                   dependencies.
#
# Each book's book.mk defines a variable a score's chart.mk may modify to
# include itself in the book.
define build_book_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)) = $${$(3)})
  $$(info $$(call bookscoresname,$(2)) = $${$$(call bookscoresname,$(2))})

  # Construct a variable to hold the list of score dependencies
  $$(eval $$(call scoredepsname,$(2)) = $$(foreach score,$${$(3)},$${$$(call scoredepsname,$${score})}))
  $$(info $$(call scoredepsname,$(2)) = $${$$(call scoredepsname,$(2))})

  # Rule to generate the book PDF
  $${BUILDDIR}/$(1)/$(2)/$(2).pdf: \
      $${BUILDDIR}/$(1)/$(2)/$(2).tex | $${BUILDDIR}/$(1)
	pdflatex -interaction=nonstopmode -file-line-error -halt-on-error -output-directory $$(dir $$@) $$<

  # Rule to generate the book tex
  $${BUILDDIR}/$(1)/$(2)/$(2).tex: \
      $${SRCDIR}/$(1)/$(2).lytex \
      $$(addprefix $${BUILDDIR}/$(1)/,$(2).ly) \
      $$(addprefix $${SRCDIR}/$(1)/,$(2)-start.ly book.mk) \
      $$(addprefix $${SRCDIR}/,$${$(3)} $${$$(bookscoredepsname $(2))} $(4)) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk books.mk) \
      $${ROOTDIR}/Makefile | $${BUILDDIR}/$(1)
	lilypond-book -I $${SRCDIR}/$(1) -I $${SRCDIR} -I $${SRCDIR}/books/common --pdf -o $$(dir $$@) $$<

  # Rule to generate the book lilypond-book input
  $${BUILDDIR}/$(1)/$(2).ly: \
      $${SRCDIR}/books/common/templates/book.ly.jinja \
      $${BUILDDIR}/$(1)/$(2).ly.d \
      $$(addsuffix .varincs.txt,$$(addprefix $${BUILDDIR}/,$${$$(call bookscoresname,$(2))})) \
      $$(addsuffix .scoreincs.txt,$$(addprefix $${BUILDDIR}/,$${$$(call bookscoresname,$(2))})) \
      $$(addprefix $${SRCDIR}/$(1)/,$(2)-start.ly) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) | $${BUILDDIR}/$(1)
	./tools/renderbook.py $$< --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --bookdir "$(1)" --bookname "$(2)" --scores $${$(3)}

  $${BUILDDIR}/$(1)/$(2).ly.d: \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) | $${BUILDDIR}/$(1)
	@echo "$$(addprefix $${SRCDIR}/,$${$${VARINCS}} $${$${SCOREINCS}})" > $$@.tmp
	if ! cmp $$@ $$@.tmp; then \
	  mv $$@.tmp $$@ ; \
	fi

  TARGETS += $${BUILDDIR}/$(1)/$(2)/$(2).pdf
endef

# Generate a rule to build a file containing variable definition files to
# include.  These are included before each song's score.
#
# Args:
#  1 - Path below SRCDIR to the song score
#  2 - List of files to include
define build_varincs_rule
  $${BUILDDIR}/$(1).varincs.txt: | $${BUILDDIR}/$(dir $(1))
	@touch $$@
	$$(foreach varinc,$(2),@echo "$${varinc}" >> $$@; )
endef

# Generate a rule to build a file containing score files to include.
#
# Args:
#  1 - Path below SRCDIR to the song score
#  2 - List of files to include
define build_scoreincs_rule
  $${BUILDDIR}/$(1).scoreincs.txt: | $${BUILDDIR}/$(dir $(1))
	@touch $$@
	$$(foreach varinc,$(2),@echo "$${varinc}" >> $$@; )
endef
