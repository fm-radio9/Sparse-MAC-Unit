`timescale 1ns/1ps
module pattern_gen #(parameter WIDTH = 8, parameter SEED = 32'hACE1)
(input  clk, reset,
output reg [WIDTH-1:0] data);

reg [31:0] lfsr;

always @(posedge clk or posedge reset)
begin
    if (reset)
        lfsr <= SEED;
    else
        lfsr <= {lfsr[30:0], lfsr[31] ^ lfsr[21] ^ lfsr[1] ^ lfsr[0]};
end

always @(posedge clk or posedge reset)
begin
    if (reset)
        data <= 0;
    else
    begin
        if (lfsr[4:0] < 5'd6)       
            data <= 0;
        else
            data <= (lfsr[7:0] % 15) + 1;
    end
end

endmodule