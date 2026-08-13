`timescale 1ns/1ps

module tb_half_adder;

reg A;
reg B;

wire Sum;
wire Carry;

half_adder uut (
    .A(A),
    .B(B),
    .Sum(Sum),
    .Carry(Carry)
);

initial begin

    $dumpfile("half_adder.vcd");
    $dumpvars(0, tb_half_adder);

    $display("--------------------------");
    $display(" A B | Sum Carry ");
    $display("--------------------------");

    A=0; B=0; #10;
    $display(" %b %b |  %b    %b",A,B,Sum,Carry);

    A=0; B=1; #10;
    $display(" %b %b |  %b    %b",A,B,Sum,Carry);

    A=1; B=0; #10;
    $display(" %b %b |  %b    %b",A,B,Sum,Carry);

    A=1; B=1; #10;
    $display(" %b %b |  %b    %b",A,B,Sum,Carry);

    $finish;

end

endmodule