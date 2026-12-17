`include "03.Transaction.sv"
`include "04.Generator.sv"
`include "05.Driver.sv"
`include "06.Monitor.sv"
`include "07.Scoreboard.sv"

class environment;
  transaction trans;
  generator gen;
  driver driv;
  monitor mon;
  scoreboard score;
  
  mailbox #(transaction) gentodriv;
  mailbox #(transaction) montosb;
  virtual inter interf;
  
   function new(virtual inter interf );
    gentodriv=new();
    montosb=new();
    this.interf=interf;
    
    gen=new(gentodriv);
    driv=new(interf,gentodriv);
     mon = new(montosb, interf);
     score=new(montosb);
  endfunction
    
    task test();
      fork
        gen.run();
        driv.run();
        mon.run();
        score.run();
      join
    endtask 
endclass
