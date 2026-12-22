module alu(
  input  [31:0] a, b,
  input  [3:0]  alu_ctrl,
  output reg [31:0] result,
  output zero
);

  always @(*) begin
    case (alu_ctrl)
      4'b0000: result = a + b;      // ADD
      4'b0001: result = a - b;      // SUB
      4'b0010: result = a & b;      // AND
      4'b0011: result = a | b;      // OR
      // 4'b0100: XOR  -> your turn
      // 4'b0101: SLT  -> your turn
      // 4'b0110: SLL  -> your turn
      // 4'b0111: SRL  -> your turn
      // 4'b1000: SRA  -> your turn
      default: result = 32'b0;
    endcase
  end

  assign zero = (result == 32'b0);

endmodule