getbookdir = $(subst ${SRCDIR}/,,$(call curdir,$(1)))

scoredepsname = $(addsuffix _SCORE_DEPS,$(call varname,$(1)))

pdfdepsname = $(addsuffix _PDF_DEPS,$(call varname,$(1)))

bookscoresname = $(addsuffix _SCORES,$(call varname,$(1)))

transposedbookscoresname = $(addsuffix _TRANSPOSED_SCORES,$(call varname,$(1)))

bookscores = $(filter-out %.jinja,$(1))

bookscorestemplates = $(filter %.jinja,$(1))

booktexname = $(addsuffix _TEX,$(call varname,$(1)))

bookpdfname = $(addsuffix _PDF,$(call varname,$(1)))

# Generate a list of inputs to build for each score in a book.
#
# Args:
#  1 - Full path to score source template (including SRCDIR prefix)
#  2 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
bookscoresfortemplates = $(subst templates/,$(2)/,$(join $(basename $(subst .jinja,,$(subst ${SRCDIR}/,,$(1)))),$(suffix $(subst .jinja,,$(1)))))


# Generate a rule to build a lilypond template transposed to a given key.
#
# Args:
#  1 - SRCDIR-relative path to the template
#  2 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
define build_transposed_template_rule =
  $$(addprefix ${BUILDDIR}/,$$(call bookscoresfortemplates,$(1),$(2))): \
      $(1) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py)
	mkdir -p $$(dir $$@)
	./tools/renderbook.py $$< -o $$@ --mode transpose --srcdir "${SRCDIR}" --builddir "${BUILDDIR}" --key $(2)
endef

# Generate a rule to build a book of songs using lilypond-book.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.lytex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build (full paths to score
#      sources)
#  6 - List of full book dependencies paths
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
  $$(eval $$(call bookscoresname,$(2)-lb) = $${$(5)})
  $$(call debug,$$(call bookscoresname,$(2)-lb) = $${$$(call bookscoresname,$(2)-lb)})

  # Construct a variable to hold the list of score dependencies
  $$(eval $$(call scoredepsname,$(2)-lb) = $$(foreach score,$${$(5)},$${$$(call scoredepsname,$${score})}))
  $$(call debug,$$(call scoredepsname,$(2)-lb) = $${$$(call scoredepsname,$(2)-lb)})

  # Construct a variable to hold the name of the generated LaTeX file
  # liypond-book generates a .tex with the same base name as its input.
  $$(eval $$(call booktexname,$(2)-lb) = $$(addsuffix .tex,$$(basename $(3))))
  $$(call debug,$$(call booktexname,$(2)-lb) = $${$$(call booktexname,$(2)-lb)})

  # Construct a variable to hold the name of the generated PDF file
  # pdflatex generates a .pdf with the same base name as its input.
  $$(eval $$(call bookpdfname,$(2)-lb) = $$(addsuffix .pdf,$(2)-lb))
  $$(call debug,$$(call bookpdfname,$(2)-lb) = $${$$(call bookpdfname,$(2)-lb)})

  # Rule to generate the book PDF
  #
  # For some reason pdflatex doesn't pick up input files correctly, so set
  # TEXINPUTS to point to sources.
  $${BUILDDIR}/$(1)/$(2)-lb/$${$$(call bookpdfname,$(2)-lb)}: \
      $${BUILDDIR}/$(1)/$(2)-lb/$${$$(call booktexname,$(2)-lb)} \
      | $${BUILDDIR}/$(1)
	mkdir -p $$(dir $$@)
	env TEXINPUTS='$${SRCDIR}/:$${SRCDIR}/$(1)/:$${SRCDIR}/books/:$${BUILDDIR}/:$${BUILDDIR}/$(1)/:$$(dir $$<):' pdflatex -interaction=nonstopmode -file-line-error -halt-on-error -output-directory $$(dir $$@) $$<

  # Rule to generate the book tex
  #
  # For some reason pdflatex run by lilypond-book doesn't pick up input files
  # correctly, so set TEXINPUTS to point to sources.
  $${BUILDDIR}/$(1)/$(2)-lb/$${$$(call booktexname,$(2)-lb)}: \
      $${SRCDIR}/$(1)/$(3) \
      $$(addprefix $${BUILDDIR}/$(1)/,$(2).ly) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4) book.mk) \
      $$(addprefix $${SRCDIR}/,$${$$(bookscoredepsname $(2)-lb)}) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk books.mk) \
      $${$(5)} \
      $(6) \
      $${ROOTDIR}/Makefile \
      | $${BUILDDIR}/$(1)
	env TEXINPUTS='$${SRCDIR}/:$${SRCDIR}/$(1)/:$${SRCDIR}/books/:$${BUILDDIR}/:$${BUILDDIR}/$(1)/:$$(dir $$<):' lilypond-book -I $${SRCDIR}/$(1) -I $${SRCDIR} -I $${SRCDIR}/books/common -I $${BUILDDIR}/$(1) -I $$(dir $${BUILDDIR}/$(1)/$(2)-lb) --pdf -o $$(dir $$@) $$<

  TARGETS += $${BUILDDIR}/$(1)/$(2)-lb/$${$$(call bookpdfname,$(2)-lb)}

  $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-lb)}: \
      $${BUILDDIR}/$(1)/$(2)-lb/$${$$(call bookpdfname,$(2)-lb)}
	$${INSTALL} -D $$< $$@

  INSTALL_TARGETS += $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-lb)}
endef

# Generate a rule to build a book of songs using lilypond-book.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.lytex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  7 - List of book dependencies paths, without SRCDIR prefix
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
define build_transposed_lilypond_book_book_rule =
$(info build_transposed_lilypond_book_book_rule)
  # Construct a variable to hold the list of transposed and not transposed
  # scores to include.
  $(eval $(call transposedbookscoresname,$(6)/$(2)-lb) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,${$(5)}),$(6))))
  $(call debug,$(call transposedbookscoresname,$(6)/$(2)-lb) = ${$(call transposedbookscoresname,$(6)/$(2)-lb)})

  # The scoredeps variables use the name of the template.  Translate the
  # dependencies to a variable named after the transposed score name.
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(eval $(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(subst ${SRCDIR}/,,${score}))}))
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(call debug,$(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6))))}))

  $(call build_lilypond_book_book_rule,$(1),$(6)/$(2),$(3),$(4),$(call transposedbookscoresname,$(6)/$(2)-lb),$(call bookscores,$(7)) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,$(7)),$(6))))
endef

# Generate a rule to build a book of songs using lyluatex.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.tex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - List of full book dependencies paths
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
define build_lyluatex_book_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)-lylua) = $${$(5)})
  $$(call debug,$$(call bookscoresname,$(2)-lylua) = $${$$(call bookscoresname,$(2)-lylua)})

  # Construct a variable to hold the list of score dependencies
  $$(eval $$(call scoredepsname,$(2)-lylua) = $$(foreach score,$${$(5)},$${$$(call scoredepsname,$${score})}))
  $$(call debug,$$(call scoredepsname,$(2)-lylua) = $${$$(call scoredepsname,$(2)-lylua)})

  # Construct a variable to hold the name of the generated PDF file
  # lualatex generates a .pdf with the same base name as its input.
  $$(eval $$(call bookpdfname,$(2)-lylua) = $$(addsuffix .pdf,$(2)-lylua))
  $$(call debug,$$(call bookpdfname,$(2)-lylua) = $${$$(call bookpdfname,$(2)-lylua)})

  # Rule to generate the book PDF
  #
  # Old versions of lyluatex don't properly support --output-dir so cd to the
  # build directory first.
  #
  # For some reason (lyluatex?) lualatex doesn't pick up input files correctly,
  # so set TEXINPUTS to point to sources.
  $${BUILDDIR}/$(1)/$(2)-lylua/$${$$(call bookpdfname,$(2)-lylua)}: \
      $${SRCDIR}/$(1)/$(3) \
      $$(addprefix $${BUILDDIR}/$(1)/,$(2).ly) \
      $$(addprefix $${BUILDDIR}/common/,lylua-include-paths.tex) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4) book.mk) \
      $$(addprefix $${SRCDIR}/,$${$$(bookscoredepsname $(2)-lylua)}) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk books.mk) \
      $${$(5)} \
      $(6) \
      $${ROOTDIR}/Makefile \
      | $${BUILDDIR}/$(1) $${BUILDDIR}/$(1)/$(2)-lylua
	(\
	  mkdir -p $$(dir $$@) && \
	  cd $$(dir $$@) && \
	  env TEXINPUTS='$${SRCDIR}/:$${SRCDIR}/$(1)/:$${SRCDIR}/books/:$${BUILDDIR}/:$${BUILDDIR}/$(1)/:$$(dir $$<):$$(dir $${BUILDDIR}/$(1)/$(2)-lylua):$$(dir $$@):' lualatex --shell-escape --interaction=nonstopmode --file-line-error --halt-on-error $$< \
	)

  $${BUILDDIR}/$(1)/$(2)-lylua:
	mkdir -p $$@

  TARGETS += $${BUILDDIR}/$(1)/$(2)-lylua/$${$$(call bookpdfname,$(2)-lylua)}

  $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-lylua)}: \
      $${BUILDDIR}/$(1)/$(2)-lylua/$${$$(call bookpdfname,$(2)-lylua)}
	$${INSTALL} -D $$< $$@

  INSTALL_TARGETS += $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-lylua)}
endef

# Generate a rule to build a transposed book of songs using lyluatex.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.lytex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  7 - List of book dependencies paths, without SRCDIR prefix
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
define build_transposed_lyluatex_book_rule =
  # Construct a variable to hold the list of transposed scores to include
  $(eval $(call transposedbookscoresname,$(6)/$(2)-lylua) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,${$(5)}),$(6))))
  $(call debug,$(call transposedbookscoresname,$(6)/$(2)-lylua) = ${$(call transposedbookscoresname,$(6)/$(2)-lylua)})

  # The scoredeps variables use the name of the template.  Translate the
  # dependencies to a variable named after the transposed score name.
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(call debug,$(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(subst ${SRCDIR}/,,${score}))}))
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(eval $(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(subst ${SRCDIR}/,,${score}))}))

  $(call build_lyluatex_book_rule,$(1),$(6)/$(2),$(3),$(4),$(call transposedbookscoresname,$(6)/$(2)-lylua),$(call bookscores,$(7)) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,$(7)),$(6))))
endef

# Generate a rule to build a book of songs using pdfpages.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.tex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - List of full book dependencies paths
#
# In addition to passed args, each score's chart.mk should define variables to
# specify files needed to build the book.  Variable names are generated with
# calls to the dependencies functions defined above:
#
#   scoredepsname - Get the name of the variable to define additional score
#                   dependencies.
#
# Each book's book.mk defines a v ariable a score's chart.mk may modify to
# include itself in the book.
define build_pdfpages_book_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)-pdfpages) = $${$(5)})
  $$(call debug,$$(call bookscoresname,$(2)-pdfpages) = $${$$(call bookscoresname,$(2)-pdfpages)})

  # Construct a variable to hold the list of score dependencies
  $$(eval $$(call scoredepsname,$(2)-pdfpages) = $$(foreach score,$${$(5)},$${$$(call scoredepsname,$${score})}))
  $$(call debug,$$(call scoredepsname,$(2)-pdfpages) = $${$$(call scoredepsname,$(2)-pdfpages)})

  # Construct a variable to hold the name of the generated PDF file
  # lualatex generates a .pdf with the same base name as its input.
  $$(eval $$(call bookpdfname,$(2)-pdfpages) = $$(addsuffix .pdf,$(2)-pdfpages))
  $$(call debug,$$(call bookpdfname,$(2)-pdfpages) = $${$$(call bookpdfname,$(2)-pdfpages)})

  # Construct a variable to hold the name of the dependency file listing the
  # score PDFs to include in the book.
  $$(eval $$(call pdfdepsname,$(2)-pdfpages) = $$(dir $${BUILDDIR}/$(1)/$(2).json)$$(call pdfdepsname,$(2)-pdfpages).d)
  $$(call debug,$$(call pdfdepsname,$(2)-pdfpages) = $${$$(call pdfdepsname,$(2)-pdfpages)})

  # Generate a dependency file listing the PDFs to be included in the book.
  $$(info include $${$$(call pdfdepsname,$(2)-pdfpages)})
  include $${$$(call pdfdepsname,$(2)-pdfpages)}

  $${$$(call pdfdepsname,$(2)-pdfpages)}: \
    ./tools/metaq.py \
    $${BUILDDIR}/$(1)/$(2).json \
    | $$(dir $$@) $${BUILDDIR}/$(1)/$(2)-pdfpages
	@echo DEPFILE: $${$$(call pdfdepsname,$(2)-pdfpages)}
	echo $${BUILDDIR}/$(1)/$(2)-pdfpages/$${$$(call bookpdfname,$(2)-pdfpages)}: $$(shell ./tools/metaq.py $${BUILDDIR}/$(1)/$(2).json --meta pdf --scores $${$(5)}) > $$@

  # Rule to generate the book PDF
  $${BUILDDIR}/$(1)/$(2)-pdfpages/$${$$(call bookpdfname,$(2)-pdfpages)}: \
      $${SRCDIR}/$(1)/$(3) \
      $$(addprefix $${BUILDDIR}/$(1)/,$(2).tex) \
      $$(addprefix $${SRCDIR}/$(1)/,$(4) book.mk) \
      $$(addprefix $${SRCDIR}/,$${$$(bookscoredepsname $(2)-pdfpages)}) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk books.mk) \
      $(6) \
      $${ROOTDIR}/Makefile \
      | $${BUILDDIR}/$(1) $${BUILDDIR}/$(1)/$(2)-pdfpages
	(\
	  mkdir -p $$(dir $$@) && \
	  cd $$(dir $$@) && \
	  env TEXINPUTS='$${SRCDIR}/:$${SRCDIR}/$(1)/:$${SRCDIR}/books/:$${BUILDDIR}/:$${BUILDDIR}/$(1)/:$$(dir $$<):$$(dir $${BUILDDIR}/$(1)/$(2)-pdfpages):$$(dir $$@):' latexmk -latex=lualatex --shell-escape --interaction=nonstopmode --file-line-error --halt-on-error $$< \
	)

  $${BUILDDIR}/$(1)/$(2)-pdfpages:
	mkdir -p $$@

  TARGETS += $${BUILDDIR}/$(1)/$(2)-pdfpages/$${$$(call bookpdfname,$(2)-pdfpages)}

  $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-pdfpages)}: \
      $${BUILDDIR}/$(1)/$(2)-pdfpages/$${$$(call bookpdfname,$(2)-pdfpages)}
	$${INSTALL} -D $$< $$@

  INSTALL_TARGETS += $${INSTALLDIR}/books/$${$$(call bookpdfname,$(2)-pdfpages)}
endef

# Generate a rule to build a transposed book of songs using pdfpages.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.pdf)
#  3 - File containing the book LaTeX source (.lytex)
#  4 - File containing the book header (without path)
#  5 - Variable name containing the list of scores to build
#  6 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  7 - List of book dependencies paths, without SRCDIR prefix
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
define build_transposed_pdfpages_book_rule =
  # Construct a variable to hold the list of transposed scores to include
  $(eval $(call transposedbookscoresname,$(6)/$(2)-pdfpages) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,${$(5)}),$(6))))
  $(call debug,$(call transposedbookscoresname,$(6)/$(2)-pdfpages) = ${$(call transposedbookscoresname,$(6)/$(2)-pdfpages)})

  # The scoredeps variables use the name of the template.  Translate the
  # dependencies to a variable named after the transposed score name.
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(call debug,$(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(subst ${SRCDIR}/,,${score}))}))
  $(foreach score,$(call bookscorestemplates,${$(5)}),$(eval $(call scoredepsname,$(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${score},$(6)))) = ${$(call scoredepsname,$(subst ${SRCDIR}/,,${score}))}))

  $(call build_pdfpages_book_rule,$(1),$(6)/$(2),$(3),$(4),$(call transposedbookscoresname,$(6)/$(2)-pdfpages),$(call bookscores,$(7)) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,$(call bookscorestemplates,$(7)),$(6))))
endef

# Generate a rule to build a book lilypond containing all scores.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.ly)
#  3 - File containing the book header (without path)
#  4 - Variable name containing the list of scores to build (full path to scores)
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
define build_book_ly_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)) = $${$(4)})
  $$(call debug,$$(call bookscoresname,$(2)) = $${$$(call bookscoresname,$(2))})

  # Rule to generate the book lilypond input
  $${BUILDDIR}/$(1)/$(2).ly: \
      $${SRCDIR}/books/common/templates/book.ly.jinja \
      $${BUILDDIR}/$(1)/$(2).ly.d \
      $${BUILDDIR}/$(1)/$(2).json \
      $$(addsuffix .varincs.txt,$${$$(call bookscoresname,$(2))}) \
      $$(addsuffix .scoreincs.txt,$${$$(call bookscoresname,$(2))}) \
      $$(addprefix $${ROOTDIR}/make/,books.mk) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) \
      | $${BUILDDIR}/$(1)
	./tools/renderbook.py $$< -o $${BUILDDIR}/$(1)/$(2).ly --mode book --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --bookname "$(2)" --bookheader "$$(addprefix $${SRCDIR}/$(1)/,$(3))" --scores $${$(4)}

  $${BUILDDIR}/$(1)/$(2).ly.d: \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) | $${BUILDDIR}/$(1)
	mkdir -p $$(dir $$@)
	echo "$$(addprefix $${SRCDIR}/,$${$${VARINCS}} $${$${SCOREINCS}})" > $$@.tmp
	if ! cmp $$@ $$@.tmp; then \
	  mv $$@.tmp $$@ ; \
	fi
endef

# Generate a rule to build a book lilypond containing all transposed scores.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.ly)
#  3 - File containing the book header (without path)
#  4 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  5 - Variable name containing the list of scores to build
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
define build_transposed_book_ly_rule =
  # Construct a variable to hold the list of transposed scores to include
  $(eval $(call transposedbookscoresname,$(4)/$(2)-ly) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${$(5)},$(4))))
  $(call debug,$(call transposedbookscoresname,$(4)/$(2)-ly) = ${$(call transposedbookscoresname,$(4)/$(2)-ly)})

  $(call build_book_ly_rule,$(1),$(4)/$(2),$(3),$(call transposedbookscoresname,$(4)/$(2)-ly))
endef

# Generate a rule to build a book tex containing all scores.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.tex)
#  3 - File containing the book header (without path)
#  4 - Variable name containing the list of scores to build (full path to scores)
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
define build_book_tex_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)) = $${$(4)})
  $$(call debug,$$(call bookscoresname,$(2)) = $${$$(call bookscoresname,$(2))})

  # Rule to generate the book latex input
  $${BUILDDIR}/$(1)/$(2).tex: \
      $${SRCDIR}/books/common/templates/book.tex.jinja \
      $${BUILDDIR}/$(1)/$(2).json \
      $$(addprefix $${ROOTDIR}/make/,books.mk) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) \
      | $${BUILDDIR}/$(1)
	./tools/renderbook.py $$< -o $${BUILDDIR}/$(1)/$(2).tex --mode book --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --bookname "$(2)" --scores $${$(4)}
endef

# Generate a rule to build a book tex containing all transposed scores.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.tex)
#  3 - File containing the book header (without path)
#  4 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  5 - Variable name containing the list of scores to build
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
define build_transposed_book_tex_rule =
  # Construct a variable to hold the list of transposed scores to include
  $(eval $(call transposedbookscoresname,$(4)/$(2)-tex) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${$(5)},$(4))))
  $(call debug,$(call transposedbookscoresname,$(4)/$(2)-tex) = ${$(call transposedbookscoresname,$(4)/$(2)-tex)})

  $(call build_book_tex_rule,$(1),$(4)/$(2),$(3),$(call transposedbookscoresname,$(4)/$(2)-tex))
endef

# Generate a rule to build a book json containing score metadata.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.json)
#  3 - File containing the book header (without path)
#  4 - Variable name containing the list of scores to build (full path to scores)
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
define build_book_json_rule =
  # Construct a variable to hold the list of scores to include
  $$(eval $$(call bookscoresname,$(2)) = $${$(4)})
  $$(call debug,$$(call bookscoresname,$(2)) = $${$$(call bookscoresname,$(2))})

  # Rule to generate the book latex input
  $${BUILDDIR}/$(1)/$(2).json: \
      $${SRCDIR}/books/common/templates/book.tex.jinja \
      $$(addsuffix chart.json,$$(dirname $$(subst templates/,,$${$(4)}))) \
      $$(addprefix $${ROOTDIR}/make/,books.mk) \
      $$(addprefix $${ROOTDIR}/make/,utils.mk) \
      $$(addprefix $${ROOTDIR}/tools/,renderbook.py) \
      $$(addprefix $${ROOTDIR}/,Makefile) \
      | $${BUILDDIR}/$(1)
	./tools/renderbook.py $$< -o $${BUILDDIR}/$(1)/$(2).json --mode json --srcdir "$${SRCDIR}" --builddir "$${BUILDDIR}" --scores $${$(4)}
endef

# Generate a rule to build a json containing all transposed score metadata.
#
# Args:
#  1 - Path below SRCDIR to the book
#  2 - Basename of the book to build (e.g. book to make book.json)
#  3 - File containing the book header (without path)
#  4 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  5 - Variable name containing the list of scores to build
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
define build_transposed_book_json_rule =
  # Construct a variable to hold the list of transposed scores to include
  $(eval $(call transposedbookscoresname,$(4)/$(2)-json) = $(call bookscores,${$(5)}) $(addprefix ${BUILDDIR}/,$(call bookscoresfortemplates,${$(5)},$(4))))
  $(call debug,$(call transposedbookscoresname,$(4)/$(2)-json) = ${$(call transposedbookscoresname,$(4)/$(2)-json)})

  $(call build_book_json_rule,$(1),$(4)/$(2),$(3),$(call transposedbookscoresname,$(4)/$(2)-json))
endef

# Generate rules to transpose book dependencies that need it.
#
# Args:
#  1 - List of full paths to dependencies
#  2 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
define build_transposed_book_dependencies_rules
  $(foreach template,$(call bookscorestemplates,$(1)),$(eval $(call build_transposed_template_rule,${template},$(2))))
endef

# Generate a rule to build a file containing variable definition files to
# include.  These are included before each song's score.
#
# Args:
#  1 - Path below SRCDIR to the song score
#  2 - List of files to include
define build_varincs_rule
  $${BUILDDIR}/$(1).varincs.txt: | $${BUILDDIR}/$(dir $(1))
	touch $$@
	$$(foreach varinc,$(2),echo "$${varinc}" >> $$@; )

  $${BUILDDIR}/$(dir $(1)):
	mkdir -p $$@
endef

# Generate a rule to build a file containing variable definition files to
# include.  These are included before each transposed song's score.
#
# Args:
#  1 - Path below SRCDIR to the song score template
#  2 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  3 - List of files to include
define build_transposed_varincs_rule
  $${BUILDDIR}/$$(call bookscoresfortemplates,$(1),$(2)).varincs.txt: \
      | $${BUILDDIR}/$(dir $(subst templates/,$(2)/,$(1)))
	touch $$@
	$$(foreach varinc,$(3),echo "$${varinc}" >> $$@; )

  $${BUILDDIR}/$(dir $(subst templates/,$(2)/,$(1))):
	mkdir -p $$@
endef

# Generate a rule to build a file containing score files to include.
#
# Args:
#  1 - Path below SRCDIR to the song score
#  2 - List of files to include
define build_scoreincs_rule
  $${BUILDDIR}/$(1).scoreincs.txt: | $${BUILDDIR}/$(dir $(1))
	touch $$@
	$$(foreach scoreinc,$(2),echo "$${scoreinc}" >> $$@; )

  $${BUILDDIR}/$(dir $(1)):
	mkdir -p $$@
endef

# Generate a rule to build a file containing transposed score files to include.
#
# Args:
#  1 - Path below SRCDIR to the song score
#  2 - Key to which to transpose (e.g. c, g, ef4, fs3), with c4 being middle C,
#      b3, the B below middle C.
#  3 - List of files to include
define build_transposed_scoreincs_rule
  $${BUILDDIR}/$$(call bookscoresfortemplates,$(1),$(2)).scoreincs.txt: \
      | $${BUILDDIR}/$(dir $(subst templates/,$(2)/,$(1)))
	touch $$@
	$$(foreach scoreinc,$(call bookscores,$(3)),echo "$${scoreinc}" >> $$@; )
	$$(foreach scoreinc,$(call bookscorestemplates,$(3)),echo "$$(addprefix ${BUILDDIR}/,$$(call bookscoresfortemplates,$${scoreinc},$(2)))" >> $$@; )

  $${BUILDDIR}/$(dir $(subst templates/,$(2)/,$(1))):
	mkdir -p $$@
endef
