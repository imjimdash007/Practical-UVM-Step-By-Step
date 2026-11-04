`include "uvm_macros.svh"
import uvm_pkg::*;

// Configure recording before run_test initial blocks can open tracked example logs.
function automatic bit questa_recording_file();
   uvm_coreservice_t cs = uvm_coreservice_t::get();
   uvm_text_tr_database db;
   if ($cast(db, cs.get_default_tr_database()))
      db.set_file_name("questa_tr.log");
   return 1;
endfunction
bit questa_recording_configured = questa_recording_file();
