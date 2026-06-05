class apb_monitor;
   virtual apb_intf inf;
   apb_trans tx;
   mailbox #(apb_trans) mon2scb;
   mailbox #(apb_trans) mon2rfr;

  
    
  function void connect(mailbox #(apb_trans) mon2scb,mon2rfr,virtual apb_intf inf);
   this.mon2scb=mon2scb;
   this.mon2rfr=mon2rfr;
   this.inf=inf;
  endfunction
  
  
  task run();
    forever begin
     @(inf.CLK_MON);/*
     $display("pready is %0d",inf.pready);
     if(inf.CLK_MON.penable && inf.pready && inf.CLK_MON.psel)*/
     // begin
      tx=new();
      get_dut();
      tx.print("monitor");
      mon2scb.put(tx);
      mon2rfr.put(tx);

     // end
     end
  endtask
  task get_dut();
     //  @(inf.CLK_MON);
/*
     //   wait(inf.CLK_MON.penable && inf.pready && inf.CLK_MON.psel);
            
       tx.psel=inf.CLK_MON.psel;
       tx.penable=inf.CLK_MON.penable;
       tx.paddr=inf.CLK_MON.paddr;
       tx.pwrite=inf.CLK_MON.pwrite;
      // tx.pwdata=inf.CLK_MON.pwdata;
          
    // capture response in same cycle when `pready` is asserted
    
    tx.pready=inf.CLK_MON.pready;
    tx.pslverr=inf.CLK_MON.pslverr;
    if(!tx.pwrite)
      begin
        tx.prdata=inf.CLK_MON.prdata;
      end
      else 
          tx.pwdata=inf.CLK_MON.pwdata;
                
   */
   
    @(inf.CLK_MON iff( inf.CLK_MON.penable && inf.CLK_MON.pready && inf.CLK_MON.psel))begin
//  if(inf.CLK_MON.penable && inf.CLK_MON.pready && inf.CLK_MON.psel)begin
//  if(inf.penable && inf.pready && inf.psel)begin
                       tx.pwrite = inf.CLK_MON.pwrite;
                       tx.paddr  = inf.CLK_MON.paddr;
                       tx.pstrb  =  inf.CLK_MON.pstrb;

          if(inf.CLK_MON.pwrite)
              tx.kind=apb_trans::WRITE;
         else
              tx.kind=apb_trans::READ;
   case(tx.kind)
   apb_trans::WRITE : begin 
                       tx.pwdata = inf.CLK_MON.pwdata;
                      end

   apb_trans::READ :  begin 
                       tx.prdata = inf.CLK_MON.prdata;
                      end
   endcase
   
  end 
  endtask
  
  
endclass

