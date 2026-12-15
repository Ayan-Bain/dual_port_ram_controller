
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.09.2026 21:24:00
// Design Name: 
// Module Name: port_interface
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

`timescale 1ns / 1ps

module port_interface #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 4
)(
    input wire clk,
    input wire rst,
    input wire valid,
    input wire we,
    input wire [ADDR_WIDTH-1:0] addr,
    input wire [DATA_WIDTH-1:0] din,
    input wire ready,
    output reg req_valid,
    output reg req_we,
    output reg [ADDR_WIDTH-1:0] req_addr,
    output reg [DATA_WIDTH-1:0] req_din
);

    always @(posedge clk) begin
        if (rst) begin
            req_valid <= 1'b0;
            req_we    <= 1'b0;
            req_addr  <= {ADDR_WIDTH{1'b0}};
            req_din   <= {DATA_WIDTH{1'b0}};
        end
        else begin
            if (valid && !req_valid) begin //Valid requested by the user is acknowledged.
                req_valid <= 1'b1;
                req_we    <= we;
                req_addr  <= addr;
                req_din   <= din;
            end
            else if (req_valid && ready) begin //Ready triggers the req_valid to be 1'b0
                req_valid <= 1'b0;
            end
        end
    end
endmodule
