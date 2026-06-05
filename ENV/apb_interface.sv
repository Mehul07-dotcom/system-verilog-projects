interface apb_intf(input logic pclk);
  logic prstn;
  logic pwrite;
  logic penable;
  logic psel;
  logic [`ADDR_WIDTH-1:0] paddr;
  logic [`DATA_WIDTH-1:0] pwdata;
  logic [`DATA_WIDTH-1:0] prdata;
  logic pready;
  logic pslverr;
  logic pstrb;
     
  
  //cloking block for driver
  clocking CLK_DRV @(posedge pclk);
      default input #1 output #0;
      output     pwrite,
                 psel,
                 penable,
                 paddr,
                 pwdata,
                 prstn,
                 pstrb;
       input     pready;

    endclocking
  
  //clocking block for monitor
  clocking CLK_MON @(posedge pclk);
      default input #0 output #0;
      	  input  pwrite,
                 psel,
                 penable,
                 pwdata,
                 paddr,
                 prstn,
                 pready,
                 prdata,
                 pslverr,
                 pstrb;
    endclocking
   
   property tr_comp;
  @(posedge pclk)  pready |=>  (!penable);
  endproperty

  assert property (tr_comp)
  else $error("//////////////////fail////////////////");
 
 
 
 modport MDP_DRV(clocking CLK_DRV);
  modport MDP_MON(clocking CLK_MON);
      
endinterface

