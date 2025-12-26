BOOKDIR := $(call getbookdir,${MAKEFILE_LIST})

COMMONDEPS := about.tex freebook.tex
LOCALDEPS := coverpage.tex introduction.tex preface.tex

BOOKDEPS := $(addprefix books/common/,$(COMMONDEPS)) $(addprefix ${BOOKDIR}/,${LOCALDEPS})

$(eval $(call build_init_rule,${BOOKDIR}))
$(eval $(call build_book_rule,${BOOKDIR},book,DAVID_W_LITTLEFIELD_BOOK_D_SCORES,${BOOKDEPS}))
