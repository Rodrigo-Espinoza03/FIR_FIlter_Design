`timescale 1ns/1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/13/2026 10:31:16 AM
// Design Name: 
// Module Name: FIR_Systolic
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
//////////////////////////////////////////////////////////////////////////////////
//Details: Using the FIR compiler for FIR filter implementation.
module FIR_Systolic
(
input wire aclk,
input wire s_axis_data_tvalid, 
output wire s_axis_data_tready,
input wire [15:0] s_axis_data_tdata, 
output wire m_axis_data_tvalid,
output wire [39:0] m_axis_data_tdata
);

fir_compiler_0 fir_compiler_0_inst
(
.aclk(aclk),
.s_axis_data_tvalid(s_axis_data_tvalid), 
.s_axis_data_tready(s_axis_data_tready),
.s_axis_data_tdata(s_axis_data_tdata),
 .m_axis_data_tvalid(m_axis_data_tvalid), 
 .m_axis_data_tdata(m_axis_data_tdata) 
 );
endmodule
