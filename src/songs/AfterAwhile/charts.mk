SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

MELODY := melody.ly
CHORDS := chords.ly
LEAD := leadsheet.ly
SCORE := leadsheet-score.ly
CHART := leadsheet-chart.ly
TITLE := leadsheet-title.ly

COMMON_DEPS := ${TITLE} ${LEAD} ${MELODY} ${CHORDS} charts.mk

# Variables to build the standalone chart
CHART_DEPS := ${COMMON_DEPS} ${CHART}

# Variables to build the book score
SCORE_INCS := leadsheet-score.ly
VAR_INCS := leadsheet-vars.ly
SCORE_DEPS := ${COMMON_DEPS}

$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},leadsheet-chart,${CHART_DEPS}))

# Define variables to include the score in a book
SCOREINCS_NAME = $(call scoreincsname,${SCOREDIR}/${SCORE})
${SCOREINCS_NAME} = $(addprefix ${SCOREDIR}/,${SCORE_INCS})

VARINCS_NAME = $(call varincsname,${SCOREDIR}/${SCORE})
${VARINCS_NAME} = $(addprefix ${SCOREDIR}/,${VAR_INCS})

SCOREDEPS_NAME = $(call scoredepsname,${SCOERDIR}/${SCORE})
${SCOREDEPS_NAME} = $(addprefix ${SCOREDIR}/,${SCORE_DEPS})

# Add chart to bokos
DAVID_W_LITTLEFIELD_BOOK_D_SCORES += ${SCOREDIR}/${SCORE}
