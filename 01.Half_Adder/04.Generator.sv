class generator;
  transaction trans;
  mailbox #(transaction) gentodriv;
  
  function new(mailbox #(transaction) gentodriv);
    this.gentodriv=gentodriv;
  endfunction
  
  task run();
    repeat(5) begin
      trans=new();
      if (trans.randomize() == 0) $fatal(1, "Randomization failed");
      gentodriv.put(trans);
      trans.display("GENERATOR");
      #3;
    end
  endtask
endclass
