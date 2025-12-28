BOOKDIR := $(call getbookdir,${MAKEFILE_LIST})

COMMONDEPS := language.ly jazz.ly
BOOKSCOMMONDEPS := about.tex freebook.tex
LOCALDEPS := coverpage.tex introduction.tex preface.tex

BOOKDEPS := $(addprefix common/,${COMMONDEPS}) $(addprefix books/common/,$(BOOKSCOMMONDEPS)) $(addprefix ${BOOKDIR}/,${LOCALDEPS})

BOOKNAME := DavidWLittlefield-BookD

LYTEX := ${BOOKNAME}-lb.lytex
LYLUA := ${BOOKNAME}-lylua.tex
BOOKHEADER := ${BOOKNAME}-header.ly

# Create build directory
$(eval $(call build_init_rule,${BOOKDIR}))

# Build book with lilypond-book
$(eval $(call build_lilypond_book_book_rule,${BOOKDIR},${BOOKNAME},${LYTEX},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${BOOKDEPS}))

# Build book with lyluatex
$(eval $(call build_lyluatex_book_rule,${BOOKDIR},${BOOKNAME},${LYLUA},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${BOOKDEPS}))

# Common rules used by both systems
$(eval $(call build_book_ly_rule,${BOOKDIR},${BOOKNAME},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES))
