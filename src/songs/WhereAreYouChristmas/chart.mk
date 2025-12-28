SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

VOICE := voice.ly
DRUMKIT := drumkit.ly

VOICE_CHARTNAME := WhereAreYouChristmas-voice
DRUMKIT_CHARTNAME := WhereAreYouChristmas-drumkit
VOICE_DRUMKIT_CHARTNAME := WhereAreYouChristmas-voice-drumkit

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},${VOICE_CHARTNAME},voice-score.ly,${VOICE} chart.mk))
$(eval $(call build_score_rule,${SCOREDIR},${DRUMKIT_CHARTNAME},drumkit-score.ly,${DRUMKIT} chart.mk))
$(eval $(call build_score_rule,${SCOREDIR},${VOICE_DRUMKIT_CHARTNAME},voice-drumkit-score.ly,${VOICE} ${DRUMKIT} chart.mk))
