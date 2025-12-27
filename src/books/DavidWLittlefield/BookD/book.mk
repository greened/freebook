BOOKDIR := $(call getbookdir,${MAKEFILE_LIST})

COMMONDEPS := about.tex freebook.tex
LOCALDEPS := coverpage.tex introduction.tex preface.tex

BOOKDEPS := $(addprefix books/common/,$(COMMONDEPS)) $(addprefix ${BOOKDIR}/,${LOCALDEPS})

BOOKNAME := DavidWLittlefield-BookD

LYTEX := ${BOOKNAME}-lb.lytex
BOOKHEADER := ${BOOKNAME}-header.ly

$(eval $(call build_init_rule,${BOOKDIR}))
$(eval $(call build_lilypond_book_book_rule,${BOOKDIR},${BOOKNAME},${LYTEX},${BOOKHEADER},DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${BOOKDEPS}))
