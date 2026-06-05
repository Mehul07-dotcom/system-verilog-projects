`include "../TEST/apb_test_pkg.sv"
`include "../ENV/apb_interface.sv"

module tb_top;

  bit pclk;
  import apb_test_pkg::*;
  apb_intf inf(pclk);
  apb_test t1;

  Apb_slave xyz (
    .PCLK    (inf.pclk),
    .PRESETn (inf.prstn),
    .PSEL    (inf.psel),
    .PENABLE (inf.penable),
    .PWRITE  (inf.pwrite),
    .PADDR   (inf.paddr),
    .PWDATA  (inf.pwdata),
    .PRDATA  (inf.prdata),
    .PSLVERR (inf.pslverr),
    .PREADY  (inf.pready),
    .PSTRB   (inf.pstrb)
  );

  initial forever #5 pclk = ~pclk;

  initial begin
    reset_x();
    fork
      reset_service();
    join_none
    run();
  end

  task run();
    t1 = new();
    t1.build();
    t1.connect(inf);
    fork
      t1.run();
    join_none

    #10;
    fork
      begin
        wait (apb_test_pkg::count == 0);
        #`DRAIN_TIME;
      end
      begin
        #`TIMEOUT;
        $fatal("terminated because of global timeout %0d", `TIMEOUT);
      end
    join_any
    disable fork;
    $finish;
  endtask

  task reset_x();
    inf.prstn   = 1'b1;
    inf.psel    = 1'b0;
    inf.penable = 1'b0;
    inf.pwrite  = 1'b0;
    inf.pwdata  = '0;
    #1;
    inf.prstn = 1'b0;
    #10;
    inf.prstn = 1'b1;
  endtask

  task reset_service();
    forever begin
      @(apb_test_pkg::reset);
      inf.prstn = 1'b0;
      $display("reset asserted");
      repeat (2) @(posedge inf.pclk);
      inf.prstn = 1'b1;
      repeat (2) @(posedge inf.pclk);
      -> apb_test_pkg::reset_done;
    end
  endtask

  final begin
    t1.env.scb.report();
    t1.env.drv.write_read_report();

    if ((t1.env.scb.pass_count > 0) && (!(t1.env.scb.fail_count))) begin
      $display("=========   =========   =========   ========== ");
      $display("=       =   =       =   =           =         ");
      $display("=       =   =       =   =           =         ");
      $display("=========   =========   =========   ==========");
      $display("=           =       =           =            = ");
      $display("=           =       =           =            =");
      $display("=           =       =   =========   =========");
    end
    else begin
      $display("=========   =========   =========   =         ");
      $display("=           =       =       =       =         ");
      $display("=           =       =       =       =         ");
      $display("=========   =========       =       =         ");
      $display("=           =       =       =       =         ");
      $display("=           =       =       =       =         ");
      $display("=           =       =   =========   =========");
    end
  end

endmodule
