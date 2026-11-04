export ROOT := $(abspath ../../..)
TOP_MODULE := tst_bench_top
QUESTA_UVM := 0
SRC_FILES :=
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/spi_ctrl ../../../rtl/common ../../../rtl/include)
VLOG_EXTRA := -f filelist -f ../../../rtl/spi_ctrl/filelist
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk
