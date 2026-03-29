`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/12/2026 06:21:34 PM
// Design Name: 
// Module Name: FIR_Filter_Serial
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
//Details: This is a serial implementation of FIR filter
// This implementation is optimized for area.
module FIR_Filter_Serial
(
input signed [DATA_WIDTH_X1-1:0] x, 
input clk, 
output reg signed [OUT_WIDTH1-1:0] y
);

localparam integer N_COEFF1=21; // number of coefficients 
localparam integer DATA_WIDTH1=19;
localparam integer DATA_WIDTH_X1=16;
localparam integer OUT_WIDTH1=DATA_WIDTH1+DATA_WIDTH_X1+$clog2(N_COEFF1);
reg signed [DATA_WIDTH_X1-1:0] x_int [0:N_COEFF1-1];
wire signed [DATA_WIDTH_X1-1:0] mux_out;
reg signed [OUT_WIDTH1-1:0] sum;
reg [4:0] count;
integer i;
wire signed [DATA_WIDTH1-1:0] h [0:N_COEFF1-1];

assign h[0]=19'sh00000;//0
assign h[1]=19'sh00071;//113
assign h[2]=19'sh00000;//0
assign h[3]=19'sh7FE7B;//-389
assign h[4]=19'sh00000;//0
assign h[5]=19'sh00453;//1107
assign h[6]=19'sh00000;//0
assign h[7]=19'sh7F513;//-2797
assign h[8]=19'sh00000;//0
assign h[9]=19'sh027BC;//10172
assign h[10]=19'sh03FE4;//16356
assign h[11]=19'sh027BC;//10172
assign h[12]=19'sh00000;//0
assign h[13]=19'sh7F513;//-2797
assign h[14]=19'sh00000;//0
assign h[15]=19'sh00453;//1107
assign h[16]=19'sh00000;//0
assign h[17]=19'sh7FE7B;//-389
assign h[18]=19'sh00000;//0
assign h[19]=19'sh00071;//113
assign h[20]=19'sh00000;//0    

//initialization
initial begin
    y<=0;
    sum<=0;
    count<=5'd0;
    for (i = 0; i < N_COEFF1; i = i + 1) begin
    x_int[i] = 0;
    end
end

always @(posedge clk) begin
    if (count==N_COEFF1-1) begin
    y<=sum+(mux_out*h[count]);
    count<=0;
    sum<=0;
    x_int[0]<=x;
    for (i = 1; i < N_COEFF1; i = i + 1) begin
    x_int[i] <= x_int[i-1];
    end
end else begin 
    sum<=sum+(mux_out*h[count]);
    count<=count+5'b1;
end
end
//create the mux
assign mux_out=x_int[count];
endmodule
