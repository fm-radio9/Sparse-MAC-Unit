`timescale 1ns/1ps
module top_fpga
(input clk,reset,
output [15:0] led);

wire [31:0] zeros,total;
wire [3:0] bitmask;
wire [15:0] acc;
wire skip;
wire [7:0] data, weight;

top_smac uut (.clk(clk),.reset(reset),.zeros(zeros),.total(total),.bitmask(bitmask),.acc(acc),.skip(skip),.data(data),.weight(weight));

assign led[0] = skip;
assign led[4:1] = bitmask;
assign led[12:5] = acc[7:0];
assign led[15:13] = zeros[2:0];
endmodule