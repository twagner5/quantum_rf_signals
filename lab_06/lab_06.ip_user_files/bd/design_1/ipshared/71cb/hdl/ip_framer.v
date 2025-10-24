
`timescale 1 ns / 1 ps

	module ip_framer #
	(
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S00_AXIS
		parameter integer C_S00_AXIS_TDATA_WIDTH	= 32,

		// Parameters of Axi Slave Bus Interface S01_AXIS
		parameter integer C_S01_AXIS_TDATA_WIDTH	= 32,

		// Parameters of Axi Master Bus Interface M00_AXIS
		parameter integer C_M00_AXIS_TDATA_WIDTH	= 32,
		parameter integer C_M00_AXIS_START_COUNT	= 32
	)
	(
		// Users to add ports here

		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S00_AXIS
		input wire  s00_axis_aclk,
		input wire  s00_axis_aresetn,
		output wire  s00_axis_tready,
		input wire [C_S00_AXIS_TDATA_WIDTH/2-1 : 0] s00_axis_tdata,
		input wire [(C_S00_AXIS_TDATA_WIDTH/8)-1 : 0] s00_axis_tstrb,
		input wire  s00_axis_tlast,
		input wire  s00_axis_tvalid,

		// Ports of Axi Slave Bus Interface S01_AXIS
		input wire  s01_axis_aclk,
		input wire  s01_axis_aresetn,
		output wire  s01_axis_tready,
		input wire [C_S01_AXIS_TDATA_WIDTH/2-1 : 0] s01_axis_tdata,
		input wire [(C_S01_AXIS_TDATA_WIDTH/8)-1 : 0] s01_axis_tstrb,
		input wire  s01_axis_tlast,
		input wire  s01_axis_tvalid,

		// Ports of Axi Master Bus Interface M00_AXIS
		input wire  m00_axis_aclk,
		input wire  m00_axis_aresetn,
		output wire  m00_axis_tvalid,
		output wire [C_M00_AXIS_TDATA_WIDTH-1 : 0] m00_axis_tdata,
		output wire [(C_M00_AXIS_TDATA_WIDTH/8)-1 : 0] m00_axis_tstrb,
		output wire  m00_axis_tlast,
		input wire  m00_axis_tready,
		
		//Control and Probe Signals
		input wire [3:0] control,
		output wire [3:0] probe
	);
    reg [23:0] valid_counter;
    reg [17:0] s_counter;
    
    reg m00_axis_tvalid_reg;
    reg [C_M00_AXIS_TDATA_WIDTH-1:0] m00_axis_tdata_reg;
    reg [C_M00_AXIS_TDATA_WIDTH/8-1:0] m00_axis_tstrb_reg;
    reg m00_axis_tlast_reg;
    
    assign m00_axis_tvalid = m00_axis_tvalid_reg;
    assign m00_axis_tstrb = m00_axis_tstrb_reg;
    assign m00_axis_tlast = m00_axis_tlast_reg;
    
    assign s00_axis_tready = m00_axis_tready;
    assign s01_axis_tready = m00_axis_tready;
    assign probe = control;
    
    always @(posedge s00_axis_aclk) begin
        if (s00_axis_aresetn==0) begin
            m00_axis_tvalid_reg <= 0;
            m00_axis_tdata_reg <= 0;
            m00_axis_tstrb_reg <= 0;
            m00_axis_tlast_reg <= 0;
        end else begin
            if (s00_axis_tready && s01_axis_tready) begin
                m00_axis_tvalid_reg <= s00_axis_tvalid && s01_axis_tvalid;
                if (s00_axis_tvalid && s01_axis_tvalid) begin
                    valid_counter <= valid_counter + 1;
                    s_counter <= s_counter + 1;
                    m00_axis_tdata_reg <= {s01_axis_tdata, s00_axis_tdata};
                    m00_axis_tstrb_reg <= {s00_axis_tstrb[1:0], s01_axis_tstrb[1:0]};    
                    m00_axis_tlast_reg <= (control >= 4'd7)? valid_counter == 24'd16777216 : s_counter == 18'd262143;   
                end else begin
                    m00_axis_tlast_reg <= 0;
                end
            end
        end
    end 
    
	assign m00_axis_tdata = control==1? {valid_counter, valid_counter} : 
	                        control==3? {s_counter, s_counter} : 
	                        m00_axis_tdata_reg;

	endmodule
