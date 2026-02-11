`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.01.2026 19:55:13
// Design Name: 
// Module Name: smulti_tb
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


module smulti_tb();

    reg clk;
    reg reset;
    reg start;
    reg [3:0] A;
    reg [3:0] B;
    wire [7:0] product;
    wire done;

    smulti dut (.clk(clk),.reset(reset),.start(start),.A(A),.B(B),.product(product),.done(done));


    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        start = 0;
        A = 0;
        B = 0;

        #10 reset = 0;


        A = 4'd3;
        B = 4'd5;    // 3 × 5 = 15
        start = 1;
        #10;
        start = 0;

        wait(done);
        #10;

        A = 4'd7;
        B = 4'd4;    // 7 × 4 = 28
        start = 1;
        #10;
        start = 0;

        wait(done);
        #10;

        A = 4'd9;
        B = 4'd3;    // 9 × 3 = 27
        start = 1;
        #10;
        start = 0;

        wait(done);
        #10;
        
        A = 4'd15;
        B = 4'd15;   // 15 × 15 = 225
        start = 1;
        #10;
        start = 0;

        wait(done);

        #50;
        $finish;
    end

endmodule

