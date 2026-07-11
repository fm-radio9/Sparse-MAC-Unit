`timescale 1ns/1ps
module tb_smac;
reg clk;
reg reset;

wire [31:0] zeros;
wire [31:0] total;
wire [3:0] bitmask;
wire [15:0] acc;
wire skip;
wire [7:0] data;
wire [7:0] weight;

top_smac uut
(.clk(clk),.reset(reset),.zeros(zeros),.total(total),.bitmask(bitmask),.acc(acc),.skip(skip),.data(data),.weight(weight));

initial begin
    $dumpfile("smac.vcd");
    $dumpvars(0,tb_smac);
end

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reset = 1;
    #10
    reset = 0;

    #10000

    $display("Total = %d", total);
    $display("Zeros = %d", zeros);

    $finish;
end

endmodule