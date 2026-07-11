`timescale 1ns/1ps

module top_smac #(parameter WIDTH=8)
(input clk,reset,
output [31:0] zeros, total,
output [3:0] bitmask,
output [2*WIDTH-1:0] acc,
output skip,
output [WIDTH-1:0] data,weight);

wire enable;
pattern_gen #(.WIDTH(WIDTH), .SEED(32'hACC1_0345)) DATA_GEN
(.clk(clk), .reset(reset),.data(data));

pattern_gen #(.WIDTH(WIDTH), .SEED(32'hDEE0_BEAD)) WEIGHT_GEN
(.clk(clk),.reset(reset),.data(weight));

zdu #(WIDTH) ZDU
(.data(data),.weight(weight),.skip(skip));

bitmask_gen MASK
(.clk(clk),.reset(reset),.skip(skip),.bitmask(bitmask));

assign enable = |bitmask;

mac_unit #(WIDTH) MAC
(.clk(clk),.reset(reset),.enable(enable),.data(data),.weight(weight),.acc(acc));

sparsity_calc SPARSE
(.clk(clk),.reset(reset),.skip(skip),.total(total),.zeros(zeros));

endmodule