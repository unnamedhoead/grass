MODULE_TOPDIR = ../../../..

include $(MODULE_TOPDIR)/include/Make/Other.make
include $(MODULE_TOPDIR)/include/Make/Python.make
include $(MODULE_TOPDIR)/include/Make/Doxygen.make

PYDIR = $(ETC)/python
GDIR = $(PYDIR)/grass
PGDIR = $(GDIR)/pygrass
DSTDIR= $(PGDIR)/raster

MODULES = abstract buffer category history raster_type rowio segment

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

#doxygen:
DOXNAME = pythonpygrass
