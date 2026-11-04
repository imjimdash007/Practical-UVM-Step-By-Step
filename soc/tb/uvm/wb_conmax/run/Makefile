export ROOT := $(abspath ../../../..)
TOP_MODULE := wb_conmax_tb_top
TEST ?= $(if $(UVM_TEST),$(UVM_TEST),wb_conmax_flat_seq_test)
UVM_LIB ?= "$(subst \,/,$(QUESTA_BIN))/../uvm-1.2"
SRC_FILES := ../../questa_uvm.sv ../tests/wb_conmax_env_tb_mod.sv ../hdl/wb_conmax_tb_top.sv ../hdl/wb_conmax_wrap.sv
INC_DIRS := $(addprefix +incdir+,../include ../src ../env ../tests ../hdl ../../common ../../../../rtl/wb_conmax ../../../../rtl/include)
VLOG_EXTRA := -f ../../../../rtl/wb_conmax/filelist
include ../../../../../scripts/questa.mk
