`timescale 1ns / 1ps
`default_nettype none

module chirp_sin 
    (
      input wire [95:0] chirp_control,
      input wire sig_valid,
      input wire sig_clk,
      input wire sig_rst,
      
      input wire  m00_axis_tready,
      output logic  m00_axis_tvalid,
      output logic [255:0] m00_axis_tdata
    );

  logic signed [31:0] f_0 = 32'sb0;
  logic signed [31:0] f_1 = 32'sb0;
  logic signed [31:0] f_step = 32'sb0;
  logic signed [31:0] freq_accumulator;
  logic [31:0] phase_accumulator;
  logic signed [31:0] freq_pipe [8:0];
  logic [31:0] phase_pipe [8:0];
  logic chirp_valid = 1'b0;

  logic signed [15:0] sin_lut [16383:0];
  logic signed [15:0] cos_lut [16383:0];
  
  initial begin
    $readmem("sin_lut.mem", sin_lut);
    $readmem("cos_lut.mem", cos_lut);
  end

  always_comb begin
    freq_pipe[0] = freq_accumulator;
    phase_pipe[0] = phase_accumulator;
    for (int i=0; i<8; i=i+1) begin
      if (freq_pipe[i] >= f_1) begin
        freq_pipe[i+1] = f_0;
      end else begin
        freq_pipe[i+1] = freq_pipe[i] + f_step;
      end
      phase_pipe[i+1] = phase_pipe[i] + freq_pipe[i];
    end
  end


  always_ff @(posedge sig_clk) begin
    if (sig_rst) begin
      f_0 <= 32'sb0;
      f_1 <= 32'sb0;
      f_step <= 32'sb0;
      freq_accumulator <= 32'sb0;
      phase_accumulator <= 32'b0;
      chirp_valid <= 1'b0;
      m00_axis_tvalid <= 1'b0;
      m00_axis_tdata <= 0; 
    end else if (sig_valid) begin
      freq_accumulator <= chirp_control[31:0];
      phase_accumulator <= 32'b0;
      f_0 <= chirp_control[31:0];
      f_1 <= chirp_control[63:32];
      f_step <= chirp_control[95:64];
      chirp_valid <= 1'b1;
      m00_axis_tvalid <= 1'b0;
      m00_axis_tdata <= 256'b0;
    end else if (chirp_valid && m00_axis_tready) begin
      freq_accumulator <= freq_pipe[8];
      phase_accumulator <= phase_pipe[8];
      m00_axis_tdata[15:0] <= {sin_lut[phase_pipe[0][31:18]], 2'b00};
      m00_axis_tdata[31:16] <= {cos_lut[phase_pipe[0][31:18]], 2'b00};
      m00_axis_tdata[47:32] <= {sin_lut[phase_pipe[1][31:18]], 2'b00};
      m00_axis_tdata[63:48] <= {cos_lut[phase_pipe[1][31:18]], 2'b00};
      m00_axis_tdata[79:64] <= {sin_lut[phase_pipe[2][31:18]], 2'b00};
      m00_axis_tdata[95:80] <= {cos_lut[phase_pipe[2][31:18]], 2'b00};
      m00_axis_tdata[111:96] <= {sin_lut[phase_pipe[3][31:18]], 2'b00};
      m00_axis_tdata[127:112] <= {cos_lut[phase_pipe[3][31:18]], 2'b00};
      m00_axis_tdata[143:128] <= {sin_lut[phase_pipe[4][31:18]], 2'b00};
      m00_axis_tdata[159:144] <= {cos_lut[phase_pipe[4][31:18]], 2'b00};
      m00_axis_tdata[175:160] <= {sin_lut[phase_pipe[5][31:18]], 2'b00};
      m00_axis_tdata[191:176] <= {cos_lut[phase_pipe[5][31:18]], 2'b00};
      m00_axis_tdata[207:192] <= {sin_lut[phase_pipe[6][31:18]], 2'b00};
      m00_axis_tdata[223:208] <= {cos_lut[phase_pipe[6][31:18]], 2'b00};
      m00_axis_tdata[239:224] <= {sin_lut[phase_pipe[7][31:18]], 2'b00};
      m00_axis_tdata[255:240] <= {cos_lut[phase_pipe[7][31:18]], 2'b00};
      m00_axis_tvalid <= 1'b1;
    end else begin
      m00_axis_tvalid <= 1'b0;
    end
  end

endmodule

`default_nettype wire
