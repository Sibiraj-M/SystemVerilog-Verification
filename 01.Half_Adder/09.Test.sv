`include "08.Environment.sv"

program test(inter interf);
  environment envn;
  
  initial begin
    envn=new(interf);
    envn.test();
    $display("PASS: 5 half-adder checks");
    $finish;
  end
endprogram
