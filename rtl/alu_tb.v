module alu_tb;
  reg  [31:0] a, b;
  reg  [3:0]  alu_ctrl;
  wire [31:0] result;
  wire zero;

  alu dut(.a(a), .b(b), .alu_ctrl(alu_ctrl), .result(result), .zero(zero));

  task check(input [31:0] expected, input [127:0] name);
    begin
      #1;
      if (result !== expected)
        $display("FAIL: %0s  got=%0d expected=%0d", name, result, expected);
      else
        $display("PASS: %0s", name);
    end
  endtask

  initial begin
    a = 5; b = 3; alu_ctrl = 4'b0000; check(8, "add");
    a = 5; b = 3; alu_ctrl = 4'b0001; check(2, "sub");
    a = 6; b = 3; alu_ctrl = 4'b0010; check(2, "and");
    a = 6; b = 3; alu_ctrl = 4'b0011; check(7, "or");

    // zero flag test
    a = 9; b = 9; alu_ctrl = 4'b0001; #1;
    if (zero !== 1'b1) $display("FAIL: zero flag"); else $display("PASS: zero flag");


    $finish;
  end
endmodule