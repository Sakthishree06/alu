//alu tb
module tb_alu;

reg [3:0] A, B;
reg [2:0] sel;

wire [3:0] result;
wire carry;

alu dut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry(carry)
);

initial begin

    $monitor("Time=%0t A=%b B=%b Sel=%b Result=%b Carry=%b",
              $time, A, B, sel, result, carry);

    A = 4'b0101;
    B = 4'b0011;

    sel = 3'b000; #10;  // Addition

    sel = 3'b001; #10;  // Subtraction

    sel = 3'b010; #10;  // AND

    sel = 3'b011; #10;  // OR

    sel = 3'b100; #10;  // XOR

    sel = 3'b101; #10;  // NOT

    sel = 3'b110; #10;  // Left Shift

    sel = 3'b111; #10;  // Right Shift

    $finish;

end

endmodule
