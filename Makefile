# Builds go through buildroot/utils/brmake
# Use BRMAKE=0 for plain make output.

# Use plain make on interactive
plain := help %config %clean list-% print% %external-deps check-package% pkg-stats
plain := $(filter $(plain),$(MAKECMDGOALS)) $(findstring show-,$(MAKECMDGOALS)) $(findstring graph-,$(MAKECMDGOALS))

ifeq ($(filter 0,$(BRMAKE))$(strip $(plain)),)
# Disable stdin
run := buildroot/utils/brmake </dev/null
else
run := $(MAKE)
endif

.PHONY: _all $(MAKECMDGOALS)

_all:
	+@$(run) --no-print-directory -C buildroot BR2_EXTERNAL=$(CURDIR) \
		$(if $(O),O=$(abspath $(O))) $(MAKECMDGOALS)

$(MAKECMDGOALS): _all
	@:
