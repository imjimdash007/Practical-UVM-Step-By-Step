export ROOT := $(abspath ../../../..)
TOP_MODULE := vga_lcd_env_top
TEST ?= $(if $(UVM_TEST),$(UVM_TEST),vga_lcd_env_test)
UVM_LIB ?= "$(subst \,/,$(QUESTA_BIN))/../uvm-1.2"
SRC_FILES := ../../questa_uvm.sv ../tests/vga_lcd_env_tb_mod.sv ../hdl/vga_lcd_env_top.sv
INC_DIRS := $(addprefix +incdir+,../include ../src ../env ../tests ../hdl ../../common ../../../../rtl/vga_lcd ../../../../rtl/include)
VLOG_EXTRA := -f ../../../../rtl/vga_lcd/filelist
VSIM_EXTRA := -voptargs=+acc
include ../../../../../scripts/questa.mk
