MODULE_TOPDIR = ../../..

include $(MODULE_TOPDIR)/include/Make/Other.make
include $(MODULE_TOPDIR)/include/Make/Python.make

PYDIR = $(ETC)/python
GDIR = $(PYDIR)/grass
DSTDIR = $(GDIR)/gunittest

# TODO: add multireport multirunner
MODULES = case gmodules loader runner checkers gutils invoker main reporters result utils

PYFILES := $(patsubst %,$(DSTDIR)/%.py,$(MODULES) __init__) $(GDIR)/__init__.py
PYCFILES := $(call pyc_files,$(PYFILES))

default: $(PYFILES) $(PYCFILES)

$(PYDIR):
	$(MKDIR) $@

$(GDIR): | $(PYDIR)
	$(MKDIR) $@

$(DSTDIR): | $(GDIR)
	$(MKDIR) $@

$(DSTDIR)/%: % | $(DSTDIR)
	$(INSTALL_DATA) $< $@
