`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 19:34:33
// Design Name: 
// Module Name: ldc
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ldc (
    input clk,
    input reset,
    input load,
    input ce,
    input [3:0] data_in,
    output reg [3:0] count,
    output tc
);

    always @(posedge clk) begin
        if (reset)
            count <= 4'b0000;
        else if (load)
            count <= data_in;
        else if (ce && count != 0)
            count <= count - 1'b1;
    end

    assign tc = (count == 0);

endmodule

