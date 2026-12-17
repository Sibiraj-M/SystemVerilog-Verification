class monitor;
  transaction trans;
  mailbox #(transaction) montosb;
  virtual inter interf;
  
  function new(mailbox #(transaction) montosb,virtual inter interf);

    this.montosb=montosb;
    this.interf=interf;
  endfunction
  
  task run();
    repeat(5)begin
      trans = new();
      #2;
      trans.a=interf.a;
      trans.b=interf.b;
      trans.sum=interf.sum;
      trans.carry=interf.carry;
      montosb.put(trans);
      trans.display("MONITOR");
      #1;
    end
  endtask
endclass
