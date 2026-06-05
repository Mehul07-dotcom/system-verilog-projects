class apb_invalid_addr_case extends apb_genrator; 
  task run();
  apb_test_pkg::raise_objection();
    
    //write of first address
    tr=new();
   if(!tr.randomize() with {tr.kind==WRITE; tr.paddr==3'b101;})
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");
   tr=new();
   if(!tr.randomize() with {tr.kind==READ; tr.paddr==3'b101;})
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");

     
   apb_test_pkg::drop_objection();
  endtask   
endclass

