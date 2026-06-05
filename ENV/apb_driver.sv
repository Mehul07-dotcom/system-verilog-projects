class apb_driver;
  typedef enum {IDLE, SETUP, ACCESS} state;
  state st;
  apb_trans tr;
  mailbox #(apb_trans) gen2drv;
  virtual apb_intf inf;

  function void connect(mailbox #(apb_trans) gen2drv, virtual apb_intf inf);
    this.gen2drv = gen2drv;
    this.inf     = inf;
  endfunction

  task run();
    forever begin
      gen2drv.get(tr);
      tr.print("driver");
      drive_DUT(tr);
    end
  endtask

  task drive_DUT(apb_trans tr);
    st = IDLE;
    forever begin
      case (st)
        IDLE: begin
          inf.CLK_DRV.psel    <= 1'b0;
          inf.CLK_DRV.penable <= 1'b0;
          @(inf.CLK_DRV);
          st = SETUP;
        end
        SETUP: begin
          inf.CLK_DRV.psel    <= 1'b1;
          inf.CLK_DRV.penable <= 1'b0;
          inf.CLK_DRV.pwrite  <= tr.pwrite;
          inf.CLK_DRV.paddr   <= tr.paddr;
          inf.CLK_DRV.pwdata  <= tr.pwdata;
          inf.CLK_DRV.pstrb   <= tr.pstrb;
          @(inf.CLK_DRV);
          st = ACCESS;
        end
        ACCESS: begin
          inf.CLK_DRV.penable <= 1'b1;
          @(posedge inf.CLK_DRV iff inf.CLK_DRV.pready);
          if (tr.pwrite)
            tr.write_count++;
          else begin
            tr.prdata = inf.prdata;
            tr.read_count++;
          end
          -> item_done;

          if (gen2drv.num() > 0) begin
            gen2drv.get(tr);
            st = SETUP;
          end else begin
            inf.CLK_DRV.psel    <= 1'b0;
            inf.CLK_DRV.penable <= 1'b0;
            @(inf.CLK_DRV);
            st = IDLE;
            break;
          end
        end
      endcase
    end
  endtask

  function void write_read_report();
    $display("total no. of write is %0d", tr.write_count);
    $display("total no. of read is %0d", tr.read_count);
  endfunction
endclass
