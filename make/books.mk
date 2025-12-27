getbookdir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

scoredepsname = $(addsuffix _SCORE_DEPS,$(call varname,$(1)))

bookscoresname = $(addsuffix _SCORES,$(call varname,$(1)))

booktexname = $(addsuffix _TEX,$(call varname,$(1)))

bookpdfname = $(addsuffix _PDF,$(call varname,$(1)))

# Generate a rule to build a book of songs using lilypond-book.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.lytex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - List of book dependencies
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
define build_lilypond_book_book_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)) = $${$(5)})
  $$(info $$(call bookscoresname,$(2)) = $${$$(call bookscoresname,$(2))})

  # Construct a variable to hold the list of score dependencies
  $$(eval $$(call scoredepsname,$(2)) = $$(foreach score,$${$(5)},$${$$(call scoredepsname,$${score})}))
  $$(info $$(call scoredepsname,$(2)) = $${$$(call scoredepsname,$(2))})

  # Construct a variable to hold the name of the generated LaTeX file
  # liypond-book generates a .tex with the same base name as its input.
  $$(eval $$(call booktexname,$(2)) = $$(addsuffix .tex,$$(basename $(3))))
  $$(info $$(call booktexname,$(2)) = $${$$(call booktexname,$(2))})

  # Construct a variable to hold the name of the generated PDF file
  # pdflatex generates a .pdf with the same base name as its input.
  $$(eval $$(call bookpdfname,$(2)) = $$(addsuffix .pdf,$$(basename $(3))))
  $$(info $$(call bookpdfname,$(2)) = $${$$(call bookpdfname,$(2))})

  # Rule to generate the book PDF
  $${BUILDDIR}/$(1)/$(2)/$${$$(call bookpdfname,$(2))}: \
      $${BUILDDIR}/$(1)/$(2)/$${$$(call booktexname,$(2))} | $${BUILDDIR}/$(1)
	pdflatex -interaction=nonstopmode -file-line-error -halt-on-error -output-directory $$(dir $$@) $$<

  # Rule to generate the book tex
  $${BUILDDIR}/$(1)/$(2)/$${$$(call booktexname,$(2))}: \
      $${SRCDIR}/$(1)/$(3) \
      $$(addprefix $${BUILDDIR}/$(1)/,$(2).ly) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4) book.mk) \
      $$(addprefix $${SRCDIR}/,$${$(5)} $${$$(bookscoredepsname $(2))} $(6)) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk books.mk) \
      $${ROOTDIR}/Makefile | $${BUILDDIR}/$(1)
	lilypond-book -I $${SRCDIR}/$(1) -I $${SRCDIR} -I $${SRCDIR}/books/common --pdf -o $$(dir $$@) $$<

  # Rule to generate the book lilypond-book input
  $${BUILDDIR}/$(1)/$(2).ly: \
      $${SRCDIR}/books/common/templates/book.ly.jinja \
      $${BUILDDIR}/$(1)/$(2).ly.d \
      $$(addsuffix .varincs.txt,$$(addprefix $${BUILDDIR}/,$${$$(call bookscoresname,$(2))})) \
      $$(addsuffix .scoreincs.txt,$$(addprefix $${BUILDDIR}/,$${$$(call bookscoresname,$(2))})) \
      $$(addprefix $${SRCDIR}/$(1)/,$(3)) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) | $${BUILDDIR}/$(1)
	./tools/renderbook.py $$< --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --bookdir "$(1)" --bookname "$(2)" --bookheader "$(4)" --scores $${$(5)}

  $${BUILDDIR}/$(1)/$(2).ly.d: \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) | $${BUILDDIR}/$(1)
	@echo "$$(addprefix $${SRCDIR}/,$${$${VARINCS}} $${$${SCOREINCS}})" > $$@.tmp
	if ! cmp $$@ $$@.tmp; then \
	  mv $$@.tmp $$@ ; \
	fi

  TARGETS += $${BUILDDIR}/$(1)/$(2)/$${$$(call bookpdfname,$(2))}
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
