module alu8(
    input [7:0] a, b,
    input [2:0] op,
    output reg [7:0] y,
    output reg carry,
    output zero
);
    always @(*) begin
        y     = 8'h00;       // defaults: every path now assigns both outputs
        carry = 1'b0;
        case (op)
            3'b000: {carry, y} = a + b;
            3'b001: {carry, y} = a + b;
            3'b010: y = a & b;
            3'b011: y = a | b;
            3'b100: y = a ^ b;
            3'b101: y = a << 1;
            // 110 and 111 keep the defaults, so y = 0 and carry = 0
        endcase
    end

    assign zero = (y == 8'h00);
endmodule