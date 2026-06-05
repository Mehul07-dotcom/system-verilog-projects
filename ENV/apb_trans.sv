class apb_trans extends sv_sequence_item;
  typedef enum {WRITE,READ}trans_kind;
  bit pwrite;
  bit penable;
  bit psel;
  rand bit [`ADDR_WIDTH-1:0] paddr;
  rand bit [`DATA_WIDTH-1:0] pwdata;
  bit [3:0]pstrb;
  //READ SIGNALS
  bit [`DATA_WIDTH-1:0] prdata;
  bit pslverr;
  bit pready;
  rand trans_kind kind;
  
  function void post_randomize();
     case(kind)
       WRITE  :pwrite=1;
       READ   :pwrite=0;
     endcase
  endfunction
  static int write_count,read_count;


  function void print(string id="");
    $display("------------%s------------",id);
    $display("trans_type||%0s",kind);
    $display("-----------%0t--------------",$time);
    $display("psel     | %0h",psel);
    $display("penable  | %0h",penable);
    $display("pwrite   | %0h",pwrite);
    $display("padder   | %0h",paddr);
    $display("pwdata   | %0h",pwdata);
    $display("prdata   | %0h",prdata);
    $display("pready   | %0h",pready);
    $display("pslverr  | %0h",pslverr);
  endfunction
  
endclass

