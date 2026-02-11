`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.01.2026 20:19:39
// Design Name: 
// Module Name: smulti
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


module smulti (
    input clk,
    input reset,
    input start,
    input [3:0] A,   
    input [3:0] B,  
    output [7:0] product,
    output done
);

    wire [3:0] count;
    wire tc;
    wire [7:0] adder_out;
//    reg load_counter;
//    reg load_product;

    // Zero padding
    wire [7:0] A_ext = {4'b0000, A};

 
    ldc ld1(.clk(clk),.reset(reset),.load(start),.ce((start|~tc)),.data_in(B),.count(count),.tc(tc));

    fadd fa1 (.a(product),.b(A_ext),.sum(adder_out));

    
    register r1 (.clk(clk),.reset((tc|reset)),.ce(~tc),.data_in(adder_out),.data_out(product));

   
//    always @(*) begin
//        load_counter = 0;
//        load_product = 0;

//        if (start) begin
//            load_counter = 1; 
//            load_product = 1; 
//        end
//        else if (!zero) begin
//            load_product = 1; 
//        end
//    end

    assign done = tc;
//    always@(*)begin
//    if(done)
//    product =8'd0;
//    end

endmodule

