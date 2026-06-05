class apb_write_read_case extends apb_genrator; 
  task run();
  apb_test_pkg::raise_objection();
    
    //write of first address
 repeat(20)begin
   tr=new();
   if(!tr.randomize() with {tr.kind==WRITE;})
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");
     end

     repeat(20)begin
   tr=new();
   if(!tr.randomize() with {tr.kind==READ;})
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");
     end

   apb_test_pkg::drop_objection();
  endtask
      
   
endclass
