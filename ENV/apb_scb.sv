class apb_scoreboard;

  apb_trans act_h,exp_h,tr;

  mailbox #(apb_trans) mon2scb;

  mailbox #(apb_trans) rfr2scb;

   static int pass_count=0;
  static  int write_pass_count=0;

    static int fail_count=0;
    static  int read_pass_count=0;

    coverage cvg_h;

//trans_kind kind;



 // apb_trans act_q[$];

 // apb_trans exp_q[$];

  

 
  

    

  function void connect(mailbox #(apb_trans) mon2scb,mailbox #(apb_trans) rfr2scb,coverage cvg_h);

   this.mon2scb=mon2scb;

    this.rfr2scb=rfr2scb;

   this.cvg_h=cvg_h;

  endfunction

  

  task run();

 // test_pkg::raise_objection();

  exp_h=new();

  act_h=new();

 // tr=new();

    forever begin

   // test_pkg::raise_objection();



    rfr2scb.get(exp_h);
   // exp_q.push_back(exp_h);

   // raise_objection();

    mon2scb.get(act_h);
 //   act_q.push_back(act_h);

        //$display("actual data at %p",act_h);

   // $display("expdata at %p",exp_h);

           compare(act_h,exp_h);

        //   cvg_h.sample(act_h);

       //  apb_test_pkg::drop_objection();

    end

   apb_test_pkg::drop_objection();

  endtask

  

   

  task compare(apb_trans act_h,apb_trans exp_h);

  //  exp_hc=exp_q.pop_front();
   // act_hc=act_q.pop_front();


if(act_h.pwrite)begin

 if((act_h.paddr==exp_h.paddr)&&(act_h.pwdata==exp_h.pwdata))begin
                    if(act_h.pwdata>0)
                        begin

                $display("[wr]--[pass]-----expected %0h === actual %0h",exp_h.pwdata,act_h.pwdata);

                pass_count++;
                write_pass_count++;

                cvg_h.sample(act_h);
end
                end

            else

                begin 

                 $display("[wr]--[fail]-----expected %0h === actual %0h",exp_h.pwdata,act_h.pwdata);

                fail_count++;

            end
end
else 
    begin






             if((act_h.paddr==exp_h.paddr)&&(act_h.prdata==exp_h.prdata))begin 
if(act_h.prdata>0)begin
                $display("[rd]--[pass]-----expected %0h === actual %0h",exp_h.prdata,act_h.prdata);

cvg_h.sample(act_h);
                pass_count++; 
                read_pass_count++;
end
                end

              else

                begin 

                 $display("[rd]--[fail]-----expected %0h === actual %0h",exp_h.prdata,act_h.prdata);

                fail_count++;

             end

end





endtask



 function void report();

 $display("in scb no of write pass is %0d",write_pass_count);
$display("in scb no of read pass is %0d",read_pass_count);


 $display("in scb no of pass is %0d",pass_count);

  $display("in scb no of fail is %0d",fail_count);

endfunction 



 
 endclass

