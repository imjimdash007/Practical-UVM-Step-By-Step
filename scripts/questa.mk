ifeq ($(OS),Windows_NT)
SHELL := cmd.exe
HOST_OS := Windows
QUESTA_BIN ?= $(shell powershell.exe -NoProfile -Command \
	"$$tool = Get-Command vsim.exe -ErrorAction SilentlyContinue; \
	if ($$tool) { Split-Path -Parent $$tool.Source; exit }; \
	$$roots = @('$(QUESTA_HOME)', '$(MODEL_TECH)', '$(MGC_HOME)'); \
	$$patterns = @('questasim*', 'questa*', 'intelFPGA*\*\questa*') | ForEach-Object { Join-Path $$env:SystemDrive $$_ }; \
	foreach ($$base in @($$env:ProgramFiles, $$env:ProgramW6432)) { if ($$base) { $$patterns += Join-Path $$base 'Siemens\*' } }; \
	$$roots += @(Get-ChildItem -Path $$patterns -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName); \
	foreach ($$root in $$roots) { if (-not $$root) { continue }; \
	foreach ($$suffix in @('', 'win64', 'bin', 'win32')) { \
	$$bin = if ($$suffix) { Join-Path $$root $$suffix } else { $$root }; \
	if (Test-Path -LiteralPath (Join-Path $$bin 'vsim.exe') -PathType Leaf) { $$bin; exit } } }")
else
HOST_OS := $(shell uname -s)
QUESTA_BIN ?= $(shell \
	if command -v vsim >/dev/null 2>&1; then dirname "$$(command -v vsim)"; \
	else \
		for root in "$(QUESTA_HOME)" "$(MODEL_TECH)" "$(MGC_HOME)" \
			/opt/questasim* /opt/questa* /opt/siemens/questa* \
			/opt/mentor/questa* /tools/questa* /tools/mentor/questa* \
			/opt/intelFPGA*/*/questa*; do \
			[ -n "$$root" ] || continue; \
			for bin in "$$root" "$$root/bin" "$$root/linux_x86_64" "$$root/linux"; do \
				if [ -x "$$bin/vsim" ]; then printf '%s\n' "$$bin"; exit; fi; \
			done; \
		done; \
	fi)
endif

QUESTA_BIN := $(strip $(QUESTA_BIN))
ifeq ($(OS),Windows_NT)
QUESTA_BIN := $(subst /,\,$(QUESTA_BIN))
VLIB ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)\vlib,vlib)
VLOG ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)\vlog,vlog)
VSIM ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)\vsim,vsim)
else
VLIB ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)/vlib,vlib)
VLOG ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)/vlog,vlog)
VSIM ?= $(if $(QUESTA_BIN),$(QUESTA_BIN)/vsim,vsim)
endif

SEED       ?= 1
QUESTA_UVM ?= 1
RUN_TIME   ?= -all
UVM_LIB    ?= mtiUvm
ifneq ($(strip $(UVM_TEST)),)
TEST       ?= $(UVM_TEST)
endif

ifeq ($(QUESTA_UVM),1)
UVM_OPTS = -L $(UVM_LIB)
TEST_OPTS = $(if $(strip $(TEST)),+UVM_TESTNAME=$(TEST))
endif

VLOG_OPTS ?= -sv -mfcu -timescale 1ns/1ps -suppress 7030 $(UVM_OPTS) -l compile.log $(INC_DIRS) $(VLOG_EXTRA)
VSIM_OPTS ?= -c -suppress 7030 $(UVM_OPTS) -l sim.log -sv_seed $(SEED) $(TEST_OPTS) $(VSIM_EXTRA)
DO_CMDS ?= onerror {quit -code 1 -f}; onbreak {quit -code 1 -f}; run $(RUN_TIME); quit -f

.PHONY: all default check clean comp compile run help

all default: run

check:
	@echo "Host OS: $(HOST_OS)"
	@echo "Questa directory: $(if $(QUESTA_BIN),$(QUESTA_BIN),PATH)"
ifeq ($(strip $(TOP_MODULE)),)
	$(error TOP_MODULE must name the simulation top)
endif
ifeq ($(OS),Windows_NT)
	@powershell.exe -NoProfile -Command "$$ErrorActionPreference = 'Stop'; foreach ($$tool in @('$(VLIB)', '$(VLOG)', '$(VSIM)')) { if (-not (Get-Command $$tool -ErrorAction SilentlyContinue)) { Write-Error ('Questa tool not found: ' + $$tool + '. Add Questa to PATH or set QUESTA_HOME or QUESTA_BIN. A licensed installation is required.'); exit 1 } }"
else
	@for tool in "$(VLIB)" "$(VLOG)" "$(VSIM)"; do \
		command -v "$$tool" >/dev/null 2>&1 || { \
			echo "ERROR: Questa tool not found: $$tool. Add Questa to PATH or set QUESTA_HOME or QUESTA_BIN. A licensed installation is required." >&2; exit 1; \
		}; \
	done
endif

work: | check
	"$(VLIB)" work

comp: work | check
	"$(VLOG)" $(VLOG_OPTS) $(SRC_FILES)

compile: comp

run: comp
	"$(VSIM)" $(VSIM_OPTS) $(TOP_MODULE) $(RUN_ARGS) -do "$(DO_CMDS)"

clean:
ifeq ($(OS),Windows_NT)
	powershell.exe -NoProfile -Command "$$ErrorActionPreference = 'Stop'; git rev-parse --show-toplevel > $$null; if ($$LASTEXITCODE -ne 0) { throw 'Cleanup requires Git and a repository to preserve tracked files.' }; foreach ($$path in @('work', 'vsim.wlf', 'compile.log', 'sim.log')) { $$tracked = git ls-files -- $$path; if ($$LASTEXITCODE -ne 0) { throw 'Cannot check tracked files.' }; if ($$tracked) { Write-Output ('Preserving tracked output: ' + $$path) } elseif (Test-Path -LiteralPath $$path) { Remove-Item -LiteralPath $$path -Recurse -Force } }"
else
	@git rev-parse --show-toplevel >/dev/null || { echo "ERROR: Cleanup requires Git and a repository to preserve tracked files." >&2; exit 1; }; \
	for path in work vsim.wlf compile.log sim.log; do \
		tracked=$$(git ls-files -- "$$path") || exit 1; \
		if [ -n "$$tracked" ]; then echo "Preserving tracked output: $$path"; \
		else rm -rf -- "$$path" || exit 1; fi; \
	done
endif

help:
	@echo "make run                    Detect Questa, compile and run this example"
	@echo "make run TEST=test_name SEED=123"
	@echo "make run RUN_TIME=100us      Run for a bounded simulation interval"
	@echo "make comp                   Compile without running"
	@echo "make check                  Show detected OS/path and check required tools"
	@echo "make clean                  Remove generated outputs"
	@echo "Questa is selected on Windows and Linux. PATH is checked before installation hints."
	@echo "Hints: QUESTA_HOME, MODEL_TECH, MGC_HOME, then common installation directories."
	@echo "Override discovery with QUESTA_BIN, or individual VLIB, VLOG and VSIM commands."
	@echo "Original simulator flows, where supplied, remain in their legacy makefiles."
