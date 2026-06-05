

class apb_reference;
  bit [7:0] ref_mem [3:0];
  apb_trans act_h,exp_h;
  mailbox #(apb_trans) mon2rfr;
  mailbox #(apb_trans) rfr2scb;

  function void connect(mailbox #(apb_trans) mon2rfr,mailbox #(apb_trans) rfr2scb);
   this.mon2rfr=mon2rfr;
   this.rfr2scb=rfr2scb;
  endfunction

  task run();
    act_h=new();
    fork
      forever begin
        @(apb_test_pkg::reset_done);
        foreach (ref_mem[i])
          ref_mem[i] = '0;
      end
    join_none
    forever
      begin
       mon2rfr.get(act_h);
        //$display("%p",exp_h);
       exp_h=new act_h;

       

       
  if(!(act_h.paddr==5 || act_h.paddr>15))
 begin
     if(act_h.pwrite)
        ref_mem[act_h.paddr] <= act_h.pwdata;
     else
        exp_h.prdata <= ref_mem[exp_h.paddr];
   end

else
          exp_h.prdata<=1'b0;


        rfr2scb.put(exp_h);
           end
  endtask
  
    
endclass

