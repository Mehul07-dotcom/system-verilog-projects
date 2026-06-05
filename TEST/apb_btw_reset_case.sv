class apb_btw_reset_case extends apb_genrator;
  bit [`ADDR_WIDTH-1:0] addr_q[$];

  task run();
    apb_test_pkg::raise_objection();

    repeat (50) begin
      tr = new();
      tr.pstrb = 4'b1111;
      if (!tr.randomize() with {tr.kind == WRITE;})
        $fatal("randomize fail");
      addr_q.push_back(tr.paddr);
      put(tr);
    end

    apb_test_pkg::trigger_reset();

    foreach (addr_q[i]) begin
      tr = new();
      tr.pstrb = 4'b0000;
      if (!tr.randomize() with {tr.kind == READ; tr.paddr == addr_q[i];})
        $fatal("randomize fail");
      put(tr);
    end

    apb_test_pkg::drop_objection();
  endtask
endclass
