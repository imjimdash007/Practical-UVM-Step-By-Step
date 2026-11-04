# Practical UVM Step By Step

Examples from the book by Srivatsa Vasudevan, with updated Questa simulation
entrypoints for Windows and Linux.

## Questa updates

The Part 3, Part 5, and SoC block-level simulation makefiles now share
[scripts/questa.mk](scripts/questa.mk). The updates provide:

- Automatic OS and installed Questa executable-path detection.
- The same `make check`, `make comp`, `make run`, and `make clean` commands
  on Windows and Linux.
- Compilation before simulation, including ordered parallel builds.
- Test/seed overrides, batch runs, and compiler/simulator error propagation.
- Preservation of tracked files during cleanup.
- Original converted VCS makefiles retained as `Makefile.vcs`.

These updates do **not** make every legacy example a validated passing test.
See [known limitations](#validation-and-known-limitations) below. Other chapters
and legacy VPI/library utilities retain their existing setup.

## Requirements

- GNU Make (`make`).
- A licensed Questa installation for the host OS, including `vlib`, `vlog`,
  `vsim`, and the appropriate precompiled UVM library for UVM examples.
- Windows PowerShell on Windows; a POSIX shell and standard utilities on Linux.
- Git for safe cleanup.

Keep the examples inside the cloned repository: updated makefiles use relative
includes to the shared helper. The makefiles do not install Questa, configure
licenses, or require `VCS_HOME` for the Questa flow.

## Quick start on Windows

From PowerShell, using this checkout:

```powershell
cd 'F:\UVM_BOOK_Srivasta\Practical-UVM-Step-By-Step'

# Part 3: grab/ungrab stimulus example
make -C .\Part_3_Stimulus_Generation\run check
make -C .\Part_3_Stimulus_Generation\run run

# Part 5: register model example
make -C .\Part_5_Advanced_Topics\registers_example\run run

# SoC: Wishbone interconnect UVM example (not the full SoC)
make -C .\soc\tb\uvm\wb_conmax\run run
```

Replace the checkout path if your repository is elsewhere.

## Quick start on Linux

From the repository root in a Linux checkout:

```sh
make -C Part_3_Stimulus_Generation/run check
make -C Part_3_Stimulus_Generation/run run
make -C Part_5_Advanced_Topics/registers_example/run run
make -C soc/tb/uvm/wb_conmax/run run
```

Alternatively, change into an example's run directory and use `make run`.
Running just `make` also compiles and runs the updated example.

## Installation detection and overrides

`make check` prints the detected OS and executable directory and checks for
the three required tools. An explicit `QUESTA_BIN` selects the executable
directory; otherwise the helper searches:

1. `vsim` on `PATH`.
2. `QUESTA_HOME`, `MODEL_TECH`, and `MGC_HOME`, if set.
3. Common installation directories under the Windows system drive and Program
   Files, or Linux `/opt` and `/tools`, including selected Siemens/Mentor and
   Intel FPGA layouts.

The search checks OS-appropriate executable subdirectories. It is not an
exhaustive scan of all disks. For custom layouts, set `QUESTA_BIN` explicitly:

```powershell
# Windows, from an example's run directory
make run "QUESTA_BIN=C:\questasim64_2024.1\win64"
make run "QUESTA_HOME=C:\Program Files\Siemens\Questa"
```

```sh
# Linux, from an example's run directory
make run QUESTA_BIN=/tools/questa/bin
make run QUESTA_HOME=/tools/custom/questa
```

Quote the entire assignment when it contains spaces. `QUESTA_HOME` is a search
hint, so an installation already on `PATH` takes precedence. Individual tools
can also be selected with `VLIB`, `VLOG`, and `VSIM`.

Part 3 and most Part 5 setups default to `mtiUvm` (UVM 1.1d in the tested
installation). SoC UVM setups select the installation's `../uvm-1.2` library
relative to `QUESTA_BIN`. For a different compatible precompiled-library
layout, pass `UVM_LIB` explicitly. UVM versions are not interchangeable for
every example.

## Commands, logs, and cleanup

From an updated simulation directory:

```sh
make check
make comp
make run
make run SEED=123
make run TEST=your_test_name SEED=123
make run RUN_TIME=100us
make help
make clean
```

`TEST` (or `UVM_TEST`) selects a registered UVM test; omit it for plain Verilog
benches. Available test names depend on the example. For instance, Part 3
supports `make run TEST=wb_env_test_priority SEED=123`.

Compiler output is written to `compile.log`; simulation output and UVM report
summaries are written to `sim.log`. Check `UVM_ERROR` and `UVM_FATAL` counts,
testbench checks, and normal completion. A bounded run reaching its time limit
is only a smoke test, **not proof of a completed functional pass**.

`make clean` removes only untracked `work`, `vsim.wlf`, `compile.log`, and
`sim.log` outputs. Save untracked logs you want to retain first. Tracked
outputs, source files, `modelsim.ini`, and example transcripts are preserved.
Design-specific waveforms/recordings are not covered by this shared cleanup.
Cleanup does not restore tracked files modified by a testbench.

To select a makefile explicitly, use `-f`:

```powershell
make -f .\Makefile.questa run
```

```sh
make -f Makefile.questa run
# Original VCS flow, where retained; requires the original VCS environment:
make -f Makefile.vcs
```

Do not use `make Makefile.questa run`: without `-f`, Make treats the filename
as a target. Explicit `Makefile.questa` selection is available in Part 3 and
Part 5; converted SoC entrypoints include the helper directly through `Makefile`.

## Validation and known limitations

Real simulations were checked on Windows 11 with Questa 2024.1. Linux
discovery, command ordering, path quoting, and safe cleanup were exercised
under WSL using test tools; **actual Linux Questa simulation is not yet
verified**.

- Part 3 grab and priority runs completed with zero UVM errors/fatals.
- Part 5 registers completed normally with zero UVM errors/fatals, but
  register-model and simulator warnings remain. Saved config DB, spanning
  phases, and reactive slave runs also report zero UVM errors/fatals.
- SoC WB conmax UVM completed normally with zero UVM errors/fatals. Saved
  Ethernet and VGA UVM runs also report zero UVM errors/fatals.
- Part 5 phase callbacks still has a compile failure involving `uvm_phase_cb`
  with the selected UVM 1.1d library.
- Part 5 CoverageClosure and SoC SPI UVM completion remain unverified.
- SoC USB requires real `usb_phy` and `generic_fifo_sc_a` implementations.
- Full-SoC runs are blocked by missing debug-master functionality and legacy
  CPU/JTAG VPI integration. Use the block-level examples instead.

These results are not a full regression across all tests and seeds.

Detailed commands and example-specific caveats:

- [Part 3 guide](Part_3_Stimulus_Generation/run/how_to.txt)
- [Part 5 guide and entrypoints](Part_5_Advanced_Topics/how_to.txt)
- [SoC guide and entrypoints](soc/how_to.txt)

Each updated simulation directory also contains `how_to.txt`.

## Original example notes

**** IMPORTANT  - PLEASE READ **********************

PLEASE FORK this repository rather than downloading a zip. I just want to be able to notify
if anybody makes  any updates or finds issues that are fixed. 

The original examples were tested on UVM-1.2 and VCS 2016.06-SP1.
I have provided a in each RUN Directory to show example is running properly.

compilation log: vcs.log
run log : simv.log

The original examples target UVM-1.2.
I have used the +UVM_NO_DEPRECATED define during compile. 

Some examples therefore may NOT Compile on uvm-1.1d. If you want such a variant, let me know, and I will do my best to address it.

If any thing is NOT clear, or missing details, please file a bug/let me know and I will do my best to fix it.

****
# Book_Examples
These are the examples for the book Practical UVM Step By Step written by Srivatsa Vasudevan


The original examples were designed to be SELF Contained.
They contain code that is REPEATED from the other examples. 

There are typically only 1-2 files in each example that are different
from the other examples. 

DO NOT GO AND PORE THROUGH EACH FILE. YOU would be wasting your time that way. 
Just look at the section below in each README to look at specific files

*********FILES CHANGED IN THIS EXAMPLE *****


<list of files changed WRT the Part 2 example> 



*************   


The rest of the files provide the surrounding environment. Updated Questa
entrypoints additionally depend on the shared helper described above.


All the directories  for the most part are organized using the approach below in all the examples for the testbenches.


env  --> This contains all the environment container files. Any Register Abstraction RALF files are here.<br>
hdl  --> Usually contains the top level testbench <br>
include --> List of include files <br>
README --> This file <br>
run --> All runtime files are kept here. The Makefile is here. <br>
src --> Sources  for the example. If it is a wishbone, there may be files in a common directory one level up depending on the example. <br>
tests --> All UVM tests are stored here <br>


