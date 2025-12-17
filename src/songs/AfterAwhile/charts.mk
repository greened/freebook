SCORE := $(call getscore,${MAKEFILE_LIST})

LEADSHEET := leadsheet.ly
CHORDS := chords.ly

$(eval $(call build_init_rule,${SCORE}))
$(eval $(call build_score_rule,${SCORE},leadsheet,${LEADSHEET} ${CHORDS}))
