# Full-SoC entrypoint; see how_to.txt for required external IP.
export ROOT := $(abspath .)
TOP_MODULE ?= exampleSOC_top
QUESTA_UVM := 0
SRC_FILES := rtl/top/dummy_slave.v rtl/top/exampleSOC_top.v rtl/top/debug_master_port.v
INC_DIRS := $(addprefix +incdir+,rtl/include rtl/common rtl/top rtl/wb_conmax rtl/vga_lcd rtl/uart16550 rtl/or1k_top rtl/tap rtl/spi_ctrl rtl/or1200 rtl/debug_if rtl/ethernet)
VLOG_EXTRA := +define+VGA_12BIT_DVI -f rtl/wb_conmax/filelist -f rtl/vga_lcd/filelist -f rtl/smii/filelist -f rtl/uart16550/filelist $(foreach d,rom ram_wb or1k_top ethernet spi_ctrl or1200 debug_if tap or1k_startup,-y rtl/$(d)) +libext+.v
RUN_TIME ?= 1us
include ../scripts/questa.mk

.PHONY: soc-ip-check
run: soc-ip-check
soc-ip-check:
	$(error Full-SoC simulation is unsupported: debug_master_port.v is an empty stub and the legacy CPU/JTAG VPI integration has no portable Questa build. Use the block-level benches; see how_to.txt)
