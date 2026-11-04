export ROOT := $(abspath ../../..)
TOP_MODULE := gpio_testbench tb_tasks
QUESTA_UVM := 0
SRC_FILES := ../../../rtl/gpio/gpio_top.v
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/gpio ../../../rtl/common ../../../rtl/include)
# The legacy RTL list references a missing UVM interface; this bench uses bare RTL.
VLOG_EXTRA := -f filelist
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk
