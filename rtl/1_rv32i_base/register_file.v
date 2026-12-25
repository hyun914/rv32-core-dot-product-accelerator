`timescale 1ns/1ps

// 32 x 32-bit register file: 1 write port (posedge), 2 asynchronous read ports.
// A read in the same cycle as a write returns the old value.
// The WB->ID bypass outside this module supplies the new one.
module register_file(
    input               clk_i,
    input               rst_ni,
    input               reg_write_i,
    input       [4:0]   rs1_i,
    input       [4:0]   rs2_i,
    input       [4:0]   rd_i,
    input       [31:0]  rd_din_i,
    output wire [31:0]  rs1_dout_o,
    output wire [31:0]  rs2_dout_o
);

    reg [31:0] rf_data [0:31];
    integer i;

    // x0 always reads as zero
    assign rs1_dout_o = (rs1_i == 5'd0) ? 32'd0 : rf_data[rs1_i];
    assign rs2_dout_o = (rs2_i == 5'd0) ? 32'd0 : rf_data[rs2_i];

    always @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
            for (i = 0; i < 32; i = i + 1)
                rf_data[i] <= 32'd0;
        end else if (reg_write_i && (rd_i != 5'd0)) begin
            rf_data[rd_i] <= rd_din_i;
        end
    end

endmodule
