
class coverage;
  // variables sampled by covergroups
  bit        tr_pwrite;
  logic [`ADDR_WIDTH-1:0] tr_paddr;
  logic [`DATA_WIDTH-1:0] tr_pwdata;
  bit        tr_pslverr;

  covergroup cg; 
  //  option.per_instance = 1;

    pwrite_cp : coverpoint tr_pwrite {
      bins read  = {0};
      bins write = {1};
    }

    paddr_cp : coverpoint tr_paddr {
      bins addr_0_3 = {[0:3]};
      bins addr_4_7 = {[4:7]};
      bins out_of_range = {[8:255]};
    }

    pwdata_cp : coverpoint tr_pwdata {
      bins zero   = {0};
      bins small1  = {[1:15]};
      bins medium1 = {[16:127]};
      bins large1  = {[128:255]};
    }

    pslverr_cp : coverpoint tr_pslverr {
      bins ok  = {0};
      bins err = {1};
    }

    // cross coverage
    pwrite_pslverr_cross : cross pwrite_cp, pslverr_cp;
    
  endgroup : cg

 

  function new();
    cg = new();
  endfunction

  
  function void sample(apb_trans tr);
    
    tr_pwrite   = tr.pwrite;
    tr_paddr    = tr.paddr;
    tr_pwdata   = tr.pwdata;
    tr_pslverr  = tr.pslverr;

    // sample the covergroup
    cg.sample();
  endfunction

endclass

//`endif

