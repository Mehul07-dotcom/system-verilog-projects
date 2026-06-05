class random_case extends apb_genrator; 
  task run();
  apb_test_pkg::raise_objection();
    
    //write of first address
 repeat(20)begin
   tr=new();
   if(!tr.randomize())
    $fatal("randomize fail");
       put(tr);
       tr.print("genrator");
     end
   apb_test_pkg::drop_objection();
  endtask
      
   
endclass

