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
    a = 6;  b = 3;  alu_ctrl = 4'b0100; check(5, "xor");
    a = 3;  b = 5;  alu_ctrl = 4'b0101; check(1, "slt true");
    a = 5;  b = 3;  alu_ctrl = 4'b0101; check(0, "slt false");
    a = 32'hFFFFFFFF; b = 1; alu_ctrl = 4'b0101; check(1, "slt negative");
    a = 1;  b = 4;  alu_ctrl = 4'b0110; check(16, "sll");
    a = 16; b = 2;  alu_ctrl = 4'b0111; check(4, "srl");
    a = 32'hFFFFFFF8; b = 1; alu_ctrl = 4'b1000; check(32'hFFFFFFFC, "sra");
    a = 32'hFFFFFFF8; b = 1; alu_ctrl = 4'b0111; check(32'h7FFFFFFC, "srl negative");


    $finish;
  end
endmodule