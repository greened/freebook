SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

VOICE := voice.ly
DRUMKIT := drumkit.ly

DRUMKIT_CHARTNAME := TakeOnMe-drumkit

CHART_INCS := ../../common/language.ly

COMMON_DEPS := ${CHART_INCS} chart.mk

DRUMKIT_DEPS := ${DRUMKIT} ${COMMON_DEPS}

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},${DRUMKIT_CHARTNAME},${SRCDIR}/${SCOREDIR}/drumkit-score.ly,${DRUMKIT_DEPS}))
