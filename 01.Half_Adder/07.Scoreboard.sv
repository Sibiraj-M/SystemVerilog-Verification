class scoreboard;
  mailbox #(transaction) montosb;
  transaction trans;
  
  function new(mailbox #(transaction) montosb);
    this.montosb=montosb;
  endfunction
  
  task run();
    repeat(5) begin
      montosb.get(trans);
      trans.display("SCOREBOARD");
      if(((trans.a^trans.b)==trans.sum)&&((trans.a&trans.b)==trans.carry))
        $display("--------------P--A--S--S--------------");
      else
        $fatal(1, "Half-adder mismatch");
    end
  endtask
endclass
