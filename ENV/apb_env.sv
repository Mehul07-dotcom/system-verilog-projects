`ifndef ENV_SV
`define ENV_SV
class apb_env;
  apb_genrator gen;
  apb_monitor mon;  
  apb_driver drv;
  apb_scoreboard scb;
  apb_reference rfr;
  coverage cvg;

  
   virtual apb_intf  inf;
  mailbox #(apb_trans) gen2drv;
  mailbox #(apb_trans) mon2scb;
  mailbox #(apb_trans) mon2rfr;
  mailbox #(apb_trans) rfr2scb;

  function void build();
    
    //memory allocation to mailbox
    gen2drv=new();
    mon2scb=new();
    mon2rfr=new();
    rfr2scb=new();
    
    //memory allocation to classes
  	 // gen=new();
    drv=new();
    mon=new();
    cvg=new();
   // cvg_h.build();
    scb=new();
    rfr=new();
        
  endfunction
  
    
  function void connect(virtual apb_intf inf);
  this.inf=inf;
    gen.connect(gen2drv);
    drv.connect(gen2drv,inf);
    mon.connect(mon2scb,mon2rfr,inf);
    scb.connect(mon2scb,rfr2scb,cvg);
    rfr.connect(mon2rfr,rfr2scb);
  endfunction
  
  
  task run;
    fork 
    gen.run();
    drv.run();
    mon.run();
    rfr.run();
    scb.run();  
    join_none
  endtask
  
endclass
`endif

