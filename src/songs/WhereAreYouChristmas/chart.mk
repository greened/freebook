SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

VOICE := voice.ly
DRUMKIT := drumkit.ly

VOICE_CHARTNAME := WhereAreYouChristmas-voice
DRUMKIT_CHARTNAME := WhereAreYouChristmas-drumkit
VOICE_DRUMKIT_CHARTNAME := WhereAreYouChristmas-voice-drumkit

CHART_INCS := ../../common/language.ly

COMMON_DEPS := ${CHART_INCS} chart.mk

VOICE_DEPS := ${VOICE} ${COMMON_DEPS}
DRUMKIT_DEPS := ${DRUMKIT} ${COMMON_DEPS}
VOICE_DRUMkIT_DEPS := ${VOICE} ${DRUMKIT} ${COMMON_DEPS}

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},${VOICE_CHARTNAME},${SRCDIR}/${SCOREDIR}/voice-score.ly,${VOICE_DEPS}))
$(eval $(call build_score_rule,${SCOREDIR},${DRUMKIT_CHARTNAME},${SRCDIR}/${SCOREDIR}/drumkit-score.ly,${DRUMKIT_DEPS}))
$(eval $(call build_score_rule,${SCOREDIR},${VOICE_DRUMKIT_CHARTNAME},${SRCDIR}/${SCOREDIR}/voice-drumkit-score.ly,${VOICE_DRUMKIT_DEPS}))
