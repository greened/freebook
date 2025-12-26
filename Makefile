include make/utils.mk
include make/charts.mk
include make/books.mk

ROOTDIR := $(call curdir,$(firstword ${MAKEFILE_LIST}))

SRCDIR := ${ROOTDIR}/src
BUILDDIR := ${ROOTDIR}/build

.DEFAULT_GOAL:= all

TARGETS =

include $(shell find . -type f -name 'chart.mk' -print)
include $(shell find . -type f -name 'book.mk' -print)

all: ${TARGETS} | ${BUILDDIR}

${BUILDDIR}:
	mkdir -p $@
