`timescale 1ns/1ns

module sm83_regfile (
    input wire clk_pi,
    input wire rst_pi,
    input wire [2:0] read_reg1_pi,
    input wire [2:0] read_reg2_pi,
    input wire [2:0] write_reg_pi,
    input wire [7:0] write_data_pi,
    input wire w_en_pi,
    output reg [7:0] read_data1_po,
    output reg [7:0] read_data2_po
);

    // 8 registers
    // A is accumulator and F are for flag bits
    // Flags: Z (Zero), N (Subtract), H (Half Carry), C (Carry), rest are 0
    // Other registers are general purpose
    reg [7:0] regA, regF, regB, regC, regD, regE, regH, regL;

    // Register pairs for 16 bit ops
    wire [15:0] regAF = {regA, regF};
    wire [15:0] regBC = {regB, regC};
    wire [15:0] regDE = {regD, regE};
    wire [15:0] regHL = {regH, regL};

    // R/W Logic
    always @(*) begin

        // Write
        // MAY NEED TO CHANGE TO REFLECT 16 BIT
        // REG PAIRS
        if(w_en_pi) begin
            case(write_data_pi)
                3'b000: regA <= write_data_pi;
                3'b001: regF <= write_data_pi;
                3'b010: regB <= write_data_pi;
                3'b011: regC <= write_data_pi;
                3'b100: regD <= write_data_pi;
                3'b101: regE <= write_data_pi;
                3'b110: regH <= write_data_pi;
                3'b111: regL <= write_data_pi;
            endcase
        end

        // Read
        // MAY NEED TO CHANGE TO REFLECT 16 BIT
        // REG PAIRS
        case(read_reg1_pi)
            3'b000: read_data1_po = regA;
            3'b001: read_data1_po = regF;
            3'b010: read_data1_po = regB;
            3'b011: read_data1_po = regC;
            3'b100: read_data1_po = regD;
            3'b101: read_data1_po = regE;
            3'b110: read_data1_po = regH;
            3'b111: read_data1_po = regL;
        endcase
        case(read_reg2_pi)
            3'b000: read_data2_po = regA;
            3'b001: read_data2_po = regF;
            3'b010: read_data2_po = regB;
            3'b011: read_data2_po = regC;
            3'b100: read_data2_po = regD;
            3'b101: read_data2_po = regE;
            3'b110: read_data2_po = regH;
            3'b111: read_data2_po = regL;
        endcase
    end
    

endmodule