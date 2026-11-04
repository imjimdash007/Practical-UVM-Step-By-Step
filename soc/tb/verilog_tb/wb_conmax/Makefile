export ROOT := $(abspath ../../..)
TOP_MODULE := test
QUESTA_UVM := 0
SRC_FILES :=
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/wb_conmax ../../../rtl/common ../../../rtl/include)
VLOG_EXTRA := -f filelist -f ../../../rtl/wb_conmax/filelist
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk
