SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

VOICE := voice.ly
DRUMKIT := drumkit.ly

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},voice-score,${VOICE}))
$(eval $(call build_score_rule,${SCOREDIR},drumkit-score,${DRUMKIT}))
$(eval $(call build_score_rule,${SCOREDIR},voice-drumkit-score,${VOICE} ${DRUMKIT}))
