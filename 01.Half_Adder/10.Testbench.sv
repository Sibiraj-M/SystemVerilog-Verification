`include "02.Interface.sv"
`include "09.Test.sv"
module testbench;
  inter interf();
  test tst(interf);
  half_adder HA (.a(interf.a),
                 .b(interf.b),
                 .sum(interf.sum),
                 .carry(interf.carry));
  
endmodule
