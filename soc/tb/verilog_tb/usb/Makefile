TOP_MODULE := test
QUESTA_UVM := 0
# Compile the USB core, not the unrelated UVM wrapper in the legacy list.
USB_IP_SOURCES ?= ../../../rtl/usb/usb_phy.v ../../../rtl/usb/generic_fifo_sc_a.v
SRC_FILES := $(filter-out ../../../rtl/usb/usb_phy.v ../../../rtl/usb/generic_fifo_sc_a.v,$(wildcard ../../../rtl/usb/*.v)) $(USB_IP_SOURCES) test_bench_top.v
INC_DIRS := $(addprefix +incdir+,. ../../../rtl/usb ../../../rtl/common ../../../rtl/include)
RUN_TIME ?= 100us
include ../../../../scripts/questa.mk

.PHONY: usb-ip-check
run: usb-ip-check
usb-ip-check:
ifeq ($(USB_IP_SOURCES),../../../rtl/usb/usb_phy.v ../../../rtl/usb/generic_fifo_sc_a.v)
	$(error USB simulation requires real usb_phy and generic_fifo_sc_a implementations; the checked-in files are empty stubs. Supply USB_IP_SOURCES="path/to/usb_phy.v path/to/generic_fifo_sc_a.v")
endif
