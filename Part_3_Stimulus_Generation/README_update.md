
There are 2 files in this directory and 2 Directories.

The grab_ungrab.sv shows a simple sequence which can be used in the example from Part2.
The priority shows how to handle priority in sequences. 

To have a complete example, use the examples in the 2 directories. These are FULLY 
 working environments.  The ONLY file that has changed in both xamples 
 
 
 Ok we copy all the files/folders from working part_2 and add sequence_2.sv in ../src/ or ../tests/
 
 To actually see these sequences in action, create these two test files in your ../tests/ folder.
wb_env_test_grab.sv & wb_env_test_priority.sv

Update ../tests/wb_test.pkg to include these new files.
 

## Running with Questa on Windows and Linux

GNU Make and a licensed Questa installation are required; cleanup also
requires Git to protect tracked outputs. The makefiles
detect the host OS and locate Questa automatically, checking:

1. `vsim` on `PATH`.
2. `QUESTA_HOME`, `MODEL_TECH`, or `MGC_HOME`, if set.
3. Common installation directories: Windows drive-root `questasim*`/`questa*`,
   Siemens under Program Files, and Intel FPGA installations; Linux
   `/opt/questasim*`, `/opt/questa*`, `/opt/siemens/questa*`,
   `/opt/mentor/questa*`, `/tools/questa*`, `/tools/mentor/questa*`,
   and Intel FPGA installations under `/opt`.

The selected installation is searched for tools directly or in its
`win64`, `win32`, `bin`, `linux_x86_64`, or `linux` subdirectory as appropriate.
`make check` displays the OS and selected directory and verifies that all
three required tools (`vlib`, `vlog`, `vsim`) exist. Missing tools stop the
build with instructions; the makefile does not install Questa or configure
its license.

From PowerShell, in the `run` directory:

```powershell
make run
```

From a Linux shell, in the same directory:

```sh
make run
```

The `-f` option selects the makefile; without it, Make treats the filename
as a target. The default [Makefile](run/Makefile) selects Questa on both
systems, so `make` also works. Explicit selection is still supported:
`make -f Makefile.questa run`.

For an installation outside the searched locations, supply its root or
the directory containing its executables (paths with spaces are supported):

```powershell
make run "QUESTA_HOME=C:\Program Files\Siemens\Questa"
make run "QUESTA_BIN=C:\questasim64_2024.1\win64"
```

```sh
make run QUESTA_HOME=/tools/custom/questa
make run QUESTA_BIN=/tools/custom/questa/bin
```

`QUESTA_BIN` overrides automatic discovery. Individual commands can also be
overridden with `VLIB`, `VLOG`, and `VSIM`.

`run` creates the work library, compiles the sources, then runs the grab
test in batch mode. To run the priority example with a specific seed:

```powershell
make run TEST=wb_env_test_priority SEED=123
```

Compilation and simulation output are saved in `compile.log` and `sim.log`.
Use `make clean` to remove generated outputs without deleting the supplied
`modelsim.ini`, example `transcript`, or tracked generated outputs.
The run setup reuses the repository's [shared Questa helper](../scripts/questa.mk).
No `VCS_HOME` setting is needed for
Questa. The original VCS flow is retained in [Makefile.vcs](run/Makefile.vcs):
on Linux, select it explicitly with `make -f Makefile.vcs`.
