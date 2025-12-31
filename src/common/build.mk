# Rule to generate lylua-include-paths.tex
${BUILDDIR}/common/lylua-include-paths.tex: \
    ${SRCDIR}/common/templates/lylua-include-paths.tex.jinja \
    $(addprefix ${ROOTDIR}/tools/,renderbook.py) \
    $(addprefix ${ROOTDIR}/,Makefile) | ${BUILDDIR}/common
	./tools/renderbook.py $< -o $@ --mode includes --srcdir "${SRCDIR}" --builddir "${BUILDDIR}" --includepaths ${SRCDIR}

${BUILDDIR}/common:
	mkdir -p $@
