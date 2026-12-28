module regfile_tb;
  reg clk, we;
  reg [4:0] rs1, rs2, rd;
  reg [31:0] wd;
  wire [31:0] rd1, rd2;

  regfile dut(.clk(clk), .we(we), .rs1(rs1), .rs2(rs2), .rd(rd), .wd(wd), .rd1(rd1), .rd2(rd2));

  always #5 clk = ~clk;

  initial begin
    clk = 0; we = 0; rs1 = 0; rs2 = 0; rd = 0; wd = 0;

    // write 100 into x1, 200 into x2
    we = 1; rd = 1; wd = 100; #10;
    rd = 2; wd = 200; #10;
    we = 0;

    // read both back
    rs1 = 1; rs2 = 2; #1;
    if (rd1 === 100 && rd2 === 200) $display("PASS: write and read"); else $display("FAIL: write and read");

    // writing to x0 must do nothing
    we = 1; rd = 0; wd = 999; #10;
    we = 0; rs1 = 0; #1;
    if (rd1 === 0) $display("PASS: x0 stays 0"); else $display("FAIL: x0 stays 0");

    // TODO: add a test that we = 0 does NOT write (try writing 55 to x3 with we = 0, then read x3)
    // TODO: add a test that reading rs1 and rs2 from the same register works
    
    we = 0; rd = 3; wd = 55; #10;
    rs1 = 3; #1;
    if (rd1 === 0) $display("PASS: no write when we=0"); else $display("FAIL: no write when we=0");

    // both read ports on the same register
    we = 1; rd = 4; wd = 77; #10;
    we = 0; rs1 = 4; rs2 = 4; #1;
    if (rd1 === 77 && rd2 === 77) $display("PASS: same register on both ports"); else $display("FAIL: same register on both ports");

    $finish;
  end
endmodule