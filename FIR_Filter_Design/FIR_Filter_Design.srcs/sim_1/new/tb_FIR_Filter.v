`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/13/2026 12:23:13 PM
// Design Name: 
// Module Name: tb_FIR_Filter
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
module tb_FIR_Filter();
localparam integer N_COEFF=21;
localparam integer DATA_WIDTH=19;
localparam integer DATA_WIDTH_X=16;
localparam integer OUT_WIDTH=DATA_WIDTH+DATA_WIDTH_X+$clog2(N_COEFF);//32
reg aclk;
reg signed [DATA_WIDTH_X-1:0] x_in;
reg [N_COEFF-1:0] frequency;
//-------------------------------------------------------
//DDS variables
//DDS variables for passband
wire m_axis_data_tvalid;
wire [15:0] m_axis_data_tdata; //input
wire m_axis_phase_tvalid;
wire signed [15:0] m_axis_phase_tdata;
//DDS variables for stopband
wire m_axis_data_tvalid1;
wire [15:0] m_axis_data_tdata1; //input
wire m_axis_phase_tvalid1;
wire signed [15:0] m_axis_phase_tdata1;
//-------------------------------------------------------
//Passband Inst.
dds_compiler_0 UUT
(
.aclk(aclk),
.m_axis_data_tvalid(m_axis_data_tvalid),
.m_axis_data_tdata(m_axis_data_tdata),
.m_axis_phase_tvalid(m_axis_phase_tvalid),
.m_axis_phase_tdata(m_axis_phase_tdata)
);

//Stopband Inst.
dds_compiler_1 UUT1 
(
.aclk(aclk),
.m_axis_data_tvalid(m_axis_data_tvalid1),
.m_axis_data_tdata(m_axis_data_tdata1),
.m_axis_phase_tvalid(m_axis_phase_tvalid1),
.m_axis_phase_tdata(m_axis_phase_tdata1)
);
//-------------------------------------------------------
//Parallel Implementation Inst.
wire signed [OUT_WIDTH-1:0]y_parallel;

FIR_Filter_Parallel FIR_Filter_Parallel_Inst 
(
.clk(aclk),
.x(x_in),
.y(y_parallel)
);
//-------------------------------------------------------
//Serial Implementation Inst. 
reg signed [DATA_WIDTH_X-1:0] x_serial;
wire [OUT_WIDTH-1:0]y_serial;

FIR_Filter_Serial FIR_Filter_Serial_Inst 
(
.clk(aclk),
.x(x_serial),
.y(y_serial)
);
//-------------------------------------------------------
//IP Core Implementation
wire s_axis_data_tvalid;
wire s_axis_data_tready;
wire m_axis_data_tvalid_1;
wire signed [39:0] y_systolic;

FIR_Systolic DUT
(
.aclk(aclk),
.s_axis_data_tvalid(s_axis_data_tvalid),
.s_axis_data_tready(s_axis_data_tready),
.s_axis_data_tdata(x_in),
.m_axis_data_tvalid(m_axis_data_tvalid_1),
.m_axis_data_tdata(y_systolic)
);
assign s_axis_data_tvalid=m_axis_data_tvalid;
//-------------------------------------------------------
//setting clock to 5MHz
localparam CLK_PERIOD=200;//200ns
initial
aclk=1'b0;
always #(CLK_PERIOD/2)
aclk=~aclk;
//-------------------------------------------------------
// Modes for parallel and systolic
reg [1:0] mode;
localparam zero=2'd0;
localparam step=2'd1;
localparam passband=2'd2;
localparam stopband=2'd3;

always @(*) begin
    case (mode)
        zero:     x_in = 16'sd0;
        step:     x_in = 16'sd1000;
        passband: x_in = m_axis_data_tdata;
        stopband: x_in = m_axis_data_tdata1;
        default:  x_in = 16'sd0;
    endcase
end
//-------------------------------------------------------
//Mode for serial
reg [1:0] mode1;
localparam zero1=2'd0;
localparam step1=2'd1;
localparam passband1=2'd2;
localparam stopband1=2'd3;
integer sample_count=0;

//maintains a sample for every 21 clk cycles
always @(posedge aclk) begin
    if (sample_count == N_COEFF-1) begin
    sample_count <= 0;
        case (mode1)
        zero1:     x_serial <= 16'sd0;
        step1:     x_serial <= 16'sd1000;
        passband1: x_serial <= m_axis_data_tdata;
        stopband1: x_serial <= m_axis_data_tdata1;
        default:   x_serial <= 16'sd0;
        endcase
    end
    else begin
    sample_count <= sample_count + 1;
    end
end
//-------------------------------------------------------
// Test sequence
initial begin
   mode=zero;mode1=zero1;frequency=21'b0;#795;//0.8 us
   mode=step;mode1=step1;#49000;//49 us
   mode=passband;mode1=passband1;frequency=21'd500000;#200000;// 200 us
   mode=stopband;mode1=stopband1;frequency=1600000;#200000;// 200 us
end
endmodule