`timescale 1ns/1ps
module tb_alu8_wave;
    reg [7:0] a, b;
    reg [2:0] op;
    wire [7:0] y;
    wire carry, zero;

    alu8 dut (.a(a), .b(b), .op(op), .y(y), .carry(carry), .zero(zero));

    initial begin
        $dumpfile("alu8_wave.vcd");
        $dumpvars(0, tb_alu8_wave);
        op = 3'b000; a = 8'd5;   b = 8'd3;   #10;
        op = 3'b000; a = 8'd200; b = 8'd100; #10;
        op = 3'b000; a = 8'd255; b = 8'd1;   #10;
        op = 3'b001; a = 8'd5;   b = 8'd3;   #10;
        op = 3'b001; a = 8'd3;   b = 8'd5;   #10;
        op = 3'b010; a = 8'd240; b = 8'd60;  #10;
        op = 3'b101; a = 8'd129; b = 8'd0;   #10;
        op = 3'b111; a = 8'd18;  b = 8'd52;  #10;
        $finish;
    end
endmodule