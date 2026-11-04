export ROOT := $(abspath ../../..)
TOP_MODULE := tb_ethernet
QUESTA_UVM := 0
SRC_FILES :=
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/ethernet ../../../rtl/common ../../../rtl/include)
VLOG_EXTRA := -f filelist -f ../../../rtl/ethernet/filelist
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk
