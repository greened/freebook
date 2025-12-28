include make/utils.mk
include make/charts.mk
include make/books.mk

ROOTDIR := $(call curdir,$(firstword ${MAKEFILE_LIST}))

SRCDIR := ${ROOTDIR}/src
BUILDDIR := ${ROOTDIR}/build
INSTALLDIR := ${ROOTDIR}/install

.DEFAULT_GOAL:= all

TARGETS =
INSTALL_TARGETS =

INSTALL := /usr/bin/install

# Set to a nonzero integer to enable debug messages.
DEBUG ?= 0

# Find all build rules for standalone charts.
include $(shell find . -type f -name 'chart.mk' -print)

# Find all build rules for books.
include $(shell find . -type f -name 'book.mk' -print)

# Find all miscellaneous build rules.
include $(shell find . -type f -name 'build.mk' -print)

all: ${TARGETS} | ${BUILDDIR}

install: ${INSTALL_TARGETS}

${BUILDDIR}:
	mkdir -p $@

${INSTALLDIR}:
	mkdir -p $@
