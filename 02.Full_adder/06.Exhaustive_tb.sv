// Standalone deterministic check of the full-adder RTL.
module full_adder_tb;
  logic a, b, c;
  wire sum, carry;
  logic [1:0] expected;
  full_adder dut(.a(a), .b(b), .c(c), .sum(sum), .carry(carry));

  initial begin
    for (int i = 0; i < 8; i++) begin
      {a, b, c} = i[2:0];
      expected = {1'b0, a} + {1'b0, b} + {1'b0, c};
      #1;
      if ({carry, sum} !== expected)
        $fatal(1, "abc=%b expected=%b got=%b", {a,b,c}, expected, {carry,sum});
    end
    $display("PASS: 8 full-adder combinations");
    $finish;
  end
endmodule
