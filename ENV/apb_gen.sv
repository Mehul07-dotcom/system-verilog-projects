`ifndef GEN_SV
`define GEN_SV
virtual class apb_genrator;
  
  apb_trans tr;
  protected mailbox #(apb_trans) gen2drv;
rand int trans_no;
constraint TRANS {soft trans_no==30;};


    
  function void connect(mailbox #(apb_trans) gen2drv);
   this.gen2drv=gen2drv;
  endfunction
  
  //must use in tastcases
  pure virtual task run();
    
    task put(apb_trans tr);
      gen2drv.put(tr);
  @(item_done);
    endtask
 
endclass
`endif

