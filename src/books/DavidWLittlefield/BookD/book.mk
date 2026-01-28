BOOKDIR := $(call getbookdir,${MAKEFILE_LIST})

COMMONDEPS := language.ly jazz.ly
BOOKSCOMMONDEPS := about.tex freebook.tex
LOCALDEPS := templates/coverpage.tex.jinja introduction.tex preface.tex

BOOKDEPS := $(addprefix ${SRCDIR}/,$(addprefix common/,${COMMONDEPS}) $(addprefix books/common/,$(BOOKSCOMMONDEPS)) $(addprefix ${BOOKDIR}/,${LOCALDEPS}))

BOOKNAME := DavidWLittlefield-BookD

LYTEX := ${BOOKNAME}-lb.lytex
LYLUA := ${BOOKNAME}-lylua.tex
BOOKHEADER := ${BOOKNAME}-header.ly

# Create build directory
$(eval $(call build_init_rule,${BOOKDIR}))

# Build book dependencies that need to be transposed.
$(eval $(call build_transposed_book_dependencies_rules,${BOOKDEPS},c4))

# Build book scores that need to be transposed.
$(eval $(call build_transposed_book_dependencies_rules,${DAVID_W_LITTLEFIELD_BOOK_D_SCORES},c4))

# Build book with lilypond-book
$(eval $(call build_transposed_lilypond_book_book_rule,${BOOKDIR},${BOOKNAME},${LYTEX},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,c4,${BOOKDEPS}))

# Build book with lyluatex
$(eval $(call build_transposed_lyluatex_book_rule,${BOOKDIR},${BOOKNAME},${LYLUA},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,c4,${BOOKDEPS}))

# Common rules used by both systems
$(eval $(call build_transposed_book_ly_rule,${BOOKDIR},${BOOKNAME},${BOOKHEADER},c4,DAVID_W_LITTLEFIELD_BOOK_D_SCORES))
