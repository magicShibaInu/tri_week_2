`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/13 16:56:26
// Design Name: 
// Module Name: add_full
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


module add_full(
input A,
input B,
input Ci,
output S,
output Co
    );
    wire S1;
    wire C;
    add_half add_half1
    (
        .A(A),
        .B(B),
        .S(S1),
        .C(C)
    );
    assign S=Ci^S1;
    //AB都为1，S1和ci都为1
   assign Co = C | (S1 & Ci);
endmodule
