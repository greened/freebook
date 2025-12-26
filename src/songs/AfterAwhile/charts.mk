SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

MELODY := melody.ly
CHORDS := chords.ly

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},leadsheet-chart,${MELODY} ${CHORDS}))

DAVID_W_LITTLEFIELD_BOOK_D_SCORES += ${SCOREDIR}/leadsheet-score.ly
