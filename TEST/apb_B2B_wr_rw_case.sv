class apb_B2B_wr_rd_case extends apb_genrator; 
bit [`ADDR_WIDTH-1:0] addr;
  task run();
  apb_test_pkg::raise_objection();
    
    //write of first address
 repeat(30)begin
   tr=new();
   tr.pstrb=4'b1111;
   if(!tr.randomize() with {tr.kind==WRITE;})
    $fatal("randomize fail");
    addr=tr.paddr;
       put(tr);
       tr.print("genrator");
   tr=new();
   tr.pstrb=4'b0000;
   if(!tr.randomize() with {tr.kind==READ; tr.paddr==addr;})
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");
     end

   apb_test_pkg::drop_objection();
  endtask
      
   
endclass
