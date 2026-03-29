`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2026 06:19:51 PM
// Design Name: 
// Module Name: FIR_Filter_Parallel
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
//Details: This is a transpose direct form parallel implementation of FIR filter
// This implementation is optimized for performance.
module FIR_Filter_Parallel
(
input signed [DATA_WIDTH_X-1:0] x, 
input clk, 
output signed [OUT_WIDTH-1:0] y
);
localparam integer N_COEFF=21; // number of coefficients 
localparam integer DATA_WIDTH=19;
localparam integer DATA_WIDTH_X=16;
localparam integer OUT_WIDTH=DATA_WIDTH+DATA_WIDTH_X+$clog2(N_COEFF);
wire signed [DATA_WIDTH-1:0] h [0:N_COEFF-1];
integer i;
reg signed [(OUT_WIDTH<<1)-1:0] delay [0:N_COEFF-2];
reg signed [OUT_WIDTH-1:0] output1=0;

assign h[0]  = 19'sh00000; // 0
assign h[1]  = 19'sh000E2; // 226
assign h[2]  = 19'sh00000; // 0
assign h[3]  = 19'sh7FCF6; // -778
assign h[4]  = 19'sh00000; // 0
assign h[5]  = 19'sh008A6; // 2214
assign h[6]  = 19'sh00000; // 0
assign h[7]  = 19'sh7EA26; // -5594
assign h[8]  = 19'sh00000; // 0
assign h[9]  = 19'sh04F78; // 20344
assign h[10] = 19'sh07FC8; // 32712
assign h[11] = 19'sh04F78; // 20344
assign h[12] = 19'sh00000; // 0
assign h[13] = 19'sh7EA26; // -5594
assign h[14] = 19'sh00000; // 0
assign h[15] = 19'sh008A6; // 2214
assign h[16] = 19'sh00000; // 0
assign h[17] = 19'sh7FCF6; // -778
assign h[18] = 19'sh00000; // 0
assign h[19] = 19'sh000E2; // 226
assign h[20] = 19'sh00000; // 0

always @(posedge clk) begin
delay[N_COEFF-2]<=x*h[N_COEFF-1];//produce delay 19
for(i=N_COEFF-3;i>=0;i=i-1) begin//start at 18
delay[i]<=delay[i+1]+(x*h[i+1]);
end
output1<=delay[0]+(x * h[0]);

end
assign y=output1;
endmodule