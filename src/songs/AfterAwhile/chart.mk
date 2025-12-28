SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

MELODY := melody.ly
CHORDS := chords.ly
LEAD := leadsheet.ly
TITLE := leadsheet-title.ly

# Score for inclusion in books
SCORE := leadsheet-score.ly

# Score for standalong chart
CHART := leadsheet-chart.ly

CHART_INCS := ../../common/language.ly ../../common/jazz.ly

COMMON_DEPS := ${TITLE} ${LEAD} ${MELODY} ${CHORDS} chart.mk

# Variables to build the standalone chart
CHART_DEPS := ${COMMON_DEPS} ${CHART_INCS} ${CHART}

# Variables to build the book score
SCORE_INCS := leadsheet-score.ly
VAR_INCS := leadsheet-vars.ly staff.ly
SCORE_DEPS := ${COMMON_DEPS}

CHARTNAME := AfterAwhile

# Rules to create standalone charts
$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_score_rule,${SCOREDIR},${CHARTNAME},leadsheet-chart.ly,${CHART_DEPS}))

# Rules to include the chart in books.
$(eval $(call build_varincs_rule,${SCOREDIR}/${SCORE},${VAR_INCS}))
$(eval $(call build_scoreincs_rule,${SCOREDIR}/${SCORE},${SCORE_INCS}))

# Define variables to hold book dependencies
SCOREDEPS_NAME = $(call scoredepsname,${SCOREDIR}/${SCORE})
$(eval ${SCOREDEPS_NAME} = $(addprefix ${SCOREDIR}/,${SCORE_DEPS}))

# Add chart to books
DAVID_W_LITTLEFIELD_BOOK_D_SCORES += ${SCOREDIR}/${SCORE}
