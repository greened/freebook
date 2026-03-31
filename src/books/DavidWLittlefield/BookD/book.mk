BOOKDIR := $(call getbookdir,${MAKEFILE_LIST})

COMMONDEPS := language.ly jazz.ly
BOOKSCOMMONDEPS := about.tex freebook.tex
LOCALDEPS := templates/coverpage.tex.jinja introduction.tex preface.tex

BOOKDEPS := $(addprefix ${SRCDIR}/,$(addprefix common/,${COMMONDEPS}) $(addprefix books/common/,$(BOOKSCOMMONDEPS)) $(addprefix ${BOOKDIR}/,${LOCALDEPS}))

BOOKNAME := DavidWLittlefield-BookD

LYTEX := ${BOOKNAME}-lb.lytex
LYLUA := ${BOOKNAME}-lylua.tex
PDFPAGES := ${BOOKNAME}-pdfpages.tex
BOOKHEADER := ${BOOKNAME}-header.ly

KEYS = c4 bf3 ef3 c5

# Create build directory
$(eval $(call build_init_rule,${BOOKDIR}))

# Build book dependencies that need to be transposed.
$(foreach key,${KEYS},$(eval $(call build_transposed_book_dependencies_rules,${BOOKDEPS},${key})))

# Build book scores that need to be transposed.
$(foreach key,${KEYS},$(eval $(call build_transposed_book_dependencies_rules,${DAVID_W_LITTLEFIELD_BOOK_D_SCORES},${key})))

# Build book with lilypond-book
#
# lilypond-book does not work with lilyglyphs, so disable for now.
#
# $(foreach key,${KEYS},$(eval $(call build_transposed_lilypond_book_book_rule,${BOOKDIR},${BOOKNAME},${LYTEX},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${key},${BOOKDEPS})))

# Build book with lyluatex
# $(foreach key,${KEYS},$(eval $(call build_transposed_lyluatex_book_rule,${BOOKDIR},${BOOKNAME},${LYLUA},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${key},${BOOKDEPS})))

# Build book with pdfpages
$(foreach key,${KEYS},$(eval $(call build_transposed_pdfpages_book_rule,${BOOKDIR},${BOOKNAME},${PDFPAGES},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${key},${BOOKDEPS})))

# Common rules used by all systems
# $(foreach key,${KEYS},$(eval $(call build_transposed_book_ly_rule,${BOOKDIR},${BOOKNAME},${BOOKHEADER},${key},DAVID_W_LITTLEFIELD_BOOK_D_SCORES)))

# Common rules used by all systems
$(foreach key,${KEYS},$(eval $(call build_transposed_book_tex_rule,${BOOKDIR},${BOOKNAME},${BOOKHEADER},${key},DAVID_W_LITTLEFIELD_BOOK_D_SCORES)))

# Common rules used by all systems
$(foreach key,${KEYS},$(eval $(call build_transposed_book_json_rule,${BOOKDIR},${BOOKNAME},${BOOKHEADER},${key},DAVID_W_LITTLEFIELD_BOOK_D_SCORES)))
