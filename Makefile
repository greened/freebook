include utils.mk

ROOTDIR := $(call curdir,${MAKEFILE_LIST})
SRCDIR := ${ROOTDIR}/src
BUILDDIR := ${ROOTDIR}/build

.DEFAULT_GOAL:= all

TARGETS =

include $(shell find . -type f -name 'charts.mk' -print)
include $(shell find . -type f -name 'book.mk' -print)

all: ${TARGETS} ${BUILDDIR}

${BUILDDIR}:
	mkdir -p $@
