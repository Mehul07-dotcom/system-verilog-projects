`ifndef DEF_SV
`define DEF_SV
class apb_test;
  apb_env env;
  apb_write_case TC1;
  apb_write_read_case TC2;
  apb_B2B_wr_rd_case TC3;
  apb_invalid_addr_case  TC4;
  random_case TC5;
  apb_btw_reset_case TC6;
  virtual apb_intf inf;
   
  function void build();
  env=new();
  //env.build();
 // apb_test_pkg::raise_objection();
    if ($test$plusargs("WRITE_TEST")) begin
     TC1=new();
     env.gen=TC1;
    end
  
    if ($test$plusargs("WRITE_READ_TEST")) begin
      TC2=new();
      env.gen=TC2;
     end
    
    if ($test$plusargs("B2B_TEST")) begin
      TC3=new();
      env.gen=TC3;
     end

     if($test$plusargs("INVALID_ADDR_TEST"))begin 
       TC4=new();
       env.gen=TC4;
         end

     if($test$plusargs("RANDOM_TEST"))begin 
        TC5=new();
        env.gen=TC5;
        end

     if ($test$plusargs("BTW_RESET_TEST")) begin
       TC6 = new();
       env.gen = TC6;
     end

   env.build();
  endfunction
  
  function void connect(virtual apb_intf  inf);

    this.inf = inf;
    env.connect(inf);
  endfunction
  
  task run();
    env.run();
  endtask
  
endclass
`endif

