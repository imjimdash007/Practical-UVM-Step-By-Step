export ROOT := $(abspath ../..)
TOP_MODULE ?= exampleSOC_top
QUESTA_UVM := 0
SRC_FILES := dummy_slave.v exampleSOC_top.v debug_master_port.v
INC_DIRS := $(addprefix +incdir+,../include ../common . ../wb_conmax ../vga_lcd ../uart16550 ../or1k_top ../tap ../spi_ctrl ../or1200 ../debug_if ../ethernet)
VLOG_EXTRA := +define+VGA_12BIT_DVI -f ../wb_conmax/filelist -f ../vga_lcd/filelist -f ../smii/filelist -f ../uart16550/filelist $(foreach d,rom ram_wb or1k_top ethernet spi_ctrl or1200 debug_if tap or1k_startup,-y ../$(d)) +libext+.v
RUN_TIME ?= 1us
include ../../../scripts/questa.mk

.PHONY: soc-ip-check
run: soc-ip-check
soc-ip-check:
	$(error Full-SoC simulation is unsupported: debug_master_port.v is an empty stub and the legacy CPU/JTAG VPI integration has no portable Questa build. Use the block-level benches; see how_to.txt)
