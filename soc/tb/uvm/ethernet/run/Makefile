export ROOT := $(abspath ../../../..)
TOP_MODULE := eth_env_top
TEST ?= $(if $(UVM_TEST),$(UVM_TEST),eth_transmit_event_sync_test)
UVM_LIB ?= "$(subst \,/,$(QUESTA_BIN))/../uvm-1.2"
SRC_FILES := ../../questa_uvm.sv ../tests/eth_env_tb_mod.sv ../hdl/eth_env_top.sv
INC_DIRS := $(addprefix +incdir+,../include ../src ../env ../tests ../hdl ../../common ../../../../rtl/ethernet ../../../../rtl/common ../../../../rtl/include)
VLOG_EXTRA := -f ../../../../rtl/ethernet/filelist
include ../../../../../scripts/questa.mk
