export ROOT := $(abspath ../../../..)
TOP_MODULE := wb_spi_env_top
TEST ?= $(if $(UVM_TEST),$(UVM_TEST),wb_spi_env_test)
UVM_LIB ?= "$(subst \,/,$(QUESTA_BIN))/../uvm-1.2"
SRC_FILES := ../../questa_uvm.sv ../tests/wb_spi_env_tb_mod.sv ../hdl/wb_spi_env_top.sv ../hdl/spi_wrap_top.sv
INC_DIRS := $(addprefix +incdir+,../include ../src ../env ../tests ../hdl ../../common ../../common/unused ../../../../rtl/spi_ctrl ../../../../rtl/include)
VLOG_EXTRA := -f ../../../../rtl/spi_ctrl/filelist
RUN_TIME ?= 100us
include ../../../../../scripts/questa.mk
