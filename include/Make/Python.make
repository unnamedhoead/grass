
PY_SOURCES := $(wildcard *.py)

ifneq ($(MAKECMDGOALS),clean)
# Older versions of Make pass command-line variables to recipes but not
# to $(shell ...). Use the same interpreter and optimization level.
PY_CACHE_ENV := PYTHONPYCACHEPREFIX=
ifeq ($(origin PATH),command line)
PY_CACHE_ENV += PATH='$(subst ','"'"',$(PATH))'
endif
ifeq ($(origin PYTHONOPTIMIZE),command line)
PY_CACHE_ENV += PYTHONOPTIMIZE='$(subst ','"'"',$(PYTHONOPTIMIZE))'
endif

# Keep bytecode in the distribution and let Python choose the cache tag
# and optimization suffix. Make uses forward slashes on all platforms.
PY_CACHE_PATTERN := $(shell $(PY_CACHE_ENV) $(PYTHON) -c \
	"import os; from importlib.util import cache_from_source; \
	print(cache_from_source('%.py').replace(os.sep, '/'))")
ifndef PY_CACHE_PATTERN
$(error Could not determine the bytecode cache path with $(PYTHON))
endif

pyc_file = $(dir $(1))$(patsubst %.py,$(PY_CACHE_PATTERN),$(notdir $(1)))

define pyc_rule
$(call pyc_file,$(1)): $(1)
	PYTHONPYCACHEPREFIX= $$(PYTHON) -m py_compile $$<
endef

# Declare each dependency and return its target. Assign the list with :=
# so reusing it does not define the same rules again.
pyc_files = $(foreach file,$(1),\
	$(eval $(call pyc_rule,$(file)))$(call pyc_file,$(file)))
endif
