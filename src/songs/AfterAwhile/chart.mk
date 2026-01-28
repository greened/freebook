SCOREDIR := $(call getscoredir,${MAKEFILE_LIST})

MELODY := melody.ly
CHORDS := chords.ly
LEAD := leadsheet.ly
TITLE := leadsheet-title.ly

# Score for inclusion in books
SCORE := templates/leadsheet-score.ly.jinja

CHART_INCS := ../../common/language.ly ../../common/jazz.ly

COMMON_DEPS := ${TITLE} ${LEAD} ${MELODY} ${CHORDS} chart.mk

# Variables to build the standalone chart
CHART_DEPS := ${COMMON_DEPS} ${CHART_INCS} ${CHART}

# Variables to build the book score
SCORE_INCS := ${SCORE}
VAR_INCS := leadsheet-vars.ly staff.ly
SCORE_DEPS := ${COMMON_DEPS}

CHARTNAME := AfterAwhile

# Rules to create standalone charts
$(eval $(call build_init_rule,${SCOREDIR}))
$(eval $(call build_transposed_score_rule,${SCOREDIR},${CHARTNAME},${SRCDIR}/${SCOREDIR}/templates/leadsheet-chart.ly.jinja,c4,${CHART_DEPS}))

# Rules to include the chart in books.
$(eval $(call build_transposed_varincs_rule,${SCOREDIR}/${SCORE},c4,$(addprefix ${SRCDIR}/${SCOREDIR}/,${VAR_INCS})))
$(eval $(call build_transposed_scoreincs_rule,${SCOREDIR}/${SCORE},c4,$(addprefix ${SCOREDIR}/,${SCORE_INCS})))

# Define variables to hold book dependencies
SCOREDEPS_NAME = $(call scoredepsname,${SCOREDIR}/${SCORE})
$(eval ${SCOREDEPS_NAME} = $(addprefix ${SCOREDIR}/,${SCORE_DEPS}))

# Add chart to books
DAVID_W_LITTLEFIELD_BOOK_D_SCORES += ${SRCDIR}/${SCOREDIR}/${SCORE}
