package apb_test_pkg;
event item_done;
event reset;
event reset_done;
int count;

task trigger_reset();
  -> reset;
  @(reset_done);
endtask

      function void raise_objection();
        count++;
        $display("raise objection count",count);
        endfunction

        function void drop_objection();
          count--;
          $display("drop objection count",count);
          endfunction

`include "../ENV/apb_define.sv"
`include "../ENV/apb_sequence_item.sv"
`include "../ENV/apb_trans.sv"
`include "../ENV/apb_gen.sv"
`include "../ENV/apb_driver.sv"
`include "../ENV/apb_monitor.sv"
`include "../ENV/apb_ref_model.sv"
`include "../ENV/apb_coverage.sv"
`include "../ENV/apb_scb.sv"
`include "../ENV/apb_env.sv"
`include "apb_random.sv"
`include "apb_write_case.sv"
`include "apb_write_read_case.sv"
`include "apb_B2B_wr_rw_case.sv"
`include "apb_invalid_addr_case.sv"
`include "apb_btw_reset_case.sv"
`include "apb_test.sv"
endpackage


