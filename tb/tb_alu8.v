module tb_alu8;
    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] y;
    wire carry, zero;
    reg [8:0] exp9;
    reg exp_zero;
    integer i, errors;

    alu8 dut (.a(a), .b(b), .op(op), .y(y), .carry(carry), .zero(zero));

    initial begin
        errors = 0;
        for (i = 0; i < 524288; i = i + 1) begin
            {op, a, b} = i;
            case (op)
                3'b000:  exp9 = a + b;
                3'b001:  exp9 = a - b;
                3'b010:  exp9 = a & b;
                3'b011:  exp9 = a | b;
                3'b100:  exp9 = a ^ b;
                3'b101:  exp9 = {1'b0, a[6:0], 1'b0};
                default: exp9 = 9'd0;
            endcase
            exp_zero = (exp9[7:0] == 8'h00);
            #1;
            if ({carry, y} !== exp9 || zero !== exp_zero) begin
                errors = errors + 1;
                if (errors <= 5)
                    $display("FAIL: op=%b a=%0d b=%0d carry=%b y=%0d expected=%b",
                             op, a, b, carry, y, exp9);
            end
        end
        if (errors == 0) $display("PASS");
        else             $display("FAILED: %0d errors", errors);
        $finish;
    end
endmodule