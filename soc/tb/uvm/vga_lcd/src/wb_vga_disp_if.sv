/***********************************************
 *                                              *
 * Examples for the book Practical UVM          *
 *                                              *
 * Copyright Srivatsa Vasudevan 2010-2016       *
 * All rights reserved                          *
 *                                              *
 * Permission is granted to use this work       * 
 * provided this notice and attached license.txt*
 * are not removed/altered while redistributing *
 * See license.txt for details                  *
 *                                              *
 ************************************************/

`ifndef WB_VGA_DISP_IF
 `define  WB_VGA_DISP_IF

interface wb_vga_disp_if();

   wire clk_p;                   // VGA pixel clock output
   wire hsync;               // horizontal sync
   wire vsync;               // vertical sync
   wire csync;               // composite sync
   wire blank;               // blanking signal
   wire [ 7:0] red, green, blue; // RGB color signals

   clocking vga_if_out_cb @(posedge clk_p);
      output 	clk_p;                   // VGA pixel clock output
      output 	hsync;               // horizontal sync
      output 	vsync;               // vertical sync
      output 	csync;               // composite sync
      output 	blank;               // blanking signal
      output 	red, green, blue; // RGB color signals
   endclocking

   clocking vga_if_in_cb @(posedge clk_p);
      input 	clk_p;                   // VGA pixel clock output
      input 	hsync;               // horizontal sync
      input 	vsync;               // vertical sync
      input 	csync;               // composite sync
      input 	blank;               // blanking signal
      input 	red, green, blue; // RGB color signals
   endclocking

   modport  vga_out_p (clocking vga_if_out_cb);
   modport  vga_in_p (clocking vga_if_in_cb);

endinterface

`endif
