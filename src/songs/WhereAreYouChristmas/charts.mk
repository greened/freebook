SCORE := $(call getscore,${MAKEFILE_LIST})

VOICE := voice.ly
DRUMKIT := drumkit.ly

$(eval $(call build_init_rule,${SCORE}))
$(eval $(call build_score_rule,${SCORE},voice,${VOICE}))
$(eval $(call build_score_rule,${SCORE},drumkit,${DRUMKIT}))
$(eval $(call build_score_rule,${SCORE},voice-drumkit,${VOICE} ${DRUMKIT}))
