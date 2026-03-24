NAME = Ain^t_We_Got_Fun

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

CHARTNAME := AintWeGotFun

KEYS = c4 bf3 ef3 c5

# Rules to create standalone charts
$(eval $(call build_init_rule,${SCOREDIR}))

$(foreach key,${KEYS},$(eval $(call build_transposed_score_rule,${SCOREDIR},${CHARTNAME},${SRCDIR}/${SCOREDIR}/templates/leadsheet-chart.ly.jinja,${key},${CHART_DEPS})))

$(foreach key,${KEYS},$(eval $(call build_transposed_score_rule,${SCOREDIR},${CHARTNAME}-noinst,${SRCDIR}/${SCOREDIR}/templates/leadsheet-chart-noinst.ly.jinja,${key},${CHART_DEPS})))

# Rules to include the chart in books.
$(foreach key,${KEYS},$(eval $(call build_transposed_varincs_rule,${SCOREDIR}/${SCORE},${key},$(addprefix ${SRCDIR}/${SCOREDIR}/,${VAR_INCS}))))
$(foreach key,${KEYS},$(eval $(call build_transposed_scoreincs_rule,${SCOREDIR}/${SCORE},${key},$(addprefix ${SCOREDIR}/,${SCORE_INCS}))))

# Define variables to hold book dependencies
SCOREDEPS_NAME = $(call scoredepsname,${SCOREDIR}/${SCORE})
$(eval ${SCOREDEPS_NAME} = $(addprefix ${SCOREDIR}/,${SCORE_DEPS}))

# Add chart to books
DAVID_W_LITTLEFIELD_BOOK_D_SCORES := ${DAVID_W_LITTLEFIELD_BOOK_D_SCORES} ${SRCDIR}/${SCOREDIR}/${SCORE}

$(info ${CHARTNAME} DAVID_W_LITTLEFIELD_BOOK_D_SCORES = ${DAVID_W_LITTLEFIELD_BOOK_D_SCORES})

ALL_JAZZ_SCORES := ${ALL_JAZZ_SCORES} ${SRCDIR}/${SCOREDIR}/${SCORE}

$(info ${CHARTNAME} ALL_JAZZ_SCORES = ${ALL_JAZZ_SCORES})
