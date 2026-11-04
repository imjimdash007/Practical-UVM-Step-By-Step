export ROOT := $(abspath ../../..)
TOP_MODULE := uart_test
QUESTA_UVM := 0
SRC_FILES :=
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/uart16550 ../../../rtl/common ../../../rtl/include)
VLOG_EXTRA := -f filelist -f ../../../rtl/uart16550/filelist
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk
