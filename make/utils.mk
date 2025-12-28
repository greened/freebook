curdir = $(abspath $(dir $(lastword $(1))))

varname = $(subst /,_,$(subst -,_,$(subst .,_,$(1))))

debug = $(if $(and ${DEBUG},$(intcmp ${DEBUG},0,on,,on)),$(info $(1)))

# Generate rules to initialize the build area for a song.
#
# Args:
#  1 - Path below SRCDIR to the song.
define build_init_rule =
  $${BUILDDIR}/$(1):
	mkdir -p $$@

  $${BUILDDIR}/$(1)/:
	mkdir -p $$@
endef
