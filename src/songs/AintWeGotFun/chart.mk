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

BOOKS := DAVID_W_LITTLEFIELD_BOOK_D_SCORES ALL_JAZZ_SCORES

$(eval $(call build_chart_in_books_rules,${SCOREDIR},${SCORE},${CHARTNAME},${KEYS},${CHART_DEPS},${VAR_INCS},${SCORE_INCS},${SCORE_DEPS},${BOOKS}))
