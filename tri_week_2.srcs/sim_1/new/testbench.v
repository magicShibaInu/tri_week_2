`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/10/13 17:10:25
// Design Name: 
// Module Name: testbench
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

module testbench;

reg a, b, cin;
wire sum, cout;
add_full uut (
.A(a),
.B(b),
.Ci(cin),
.S(sum),
.Co(cout));
initial begin
$monitor("A=%b, B=%b, Cin=%b |Sum=%b, Cout=%b", a, b, cin, sum, cout);
a= 0; b = 0; cin= 0; #10;
a=0; b =0; cin= 1; #10;
a =0;b= 1; cin= 0; #10;
a=0; b=1; cin=1; #10;
a=1;b= 0; cin=0; #10;
a=1;b=0; cin=1; #10;
a=1;b=1; cin=0; #10;
a=1;b=1; cin=1; #10;
$finish;
end

endmodule