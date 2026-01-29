`timescale 1ns/1ns

// Opcodes from: https://www.pastraiser.com/cpu/gameboy/gameboy_opcodes.html

`define NOP 16'h0
`define LD_BC_n16 16'h01
`define LD_addrBC_A 16'h02
`define INC_BC 16'h03
`define INC_B 16'h04
`define DEC_B 16'h05
`define LD_B_d8 16'h06
`define RLCA 16'h07
`define LD_a16_sp 16'h08
`define ADD_HL_BC 16'h09
`define LD_A_BC 16'h0A
`define DEC_BC 16'h0B
`define INC_C 16'h0C
`define DEC_C 16'h0D
`define LD_C_D8 16'h0E
`define RRCA 16'h0F

`define STOP_0 16'h10
`define LD_DE_D16 16'h11
`define LD_DE_A 16'h12
`define INC_DE 16'h13
`define INC_D 16'h14
`define DEC_D 16'h15
`define LD_H_D8 16'h16
`define RLA 16'h17
`define JR_R8 16'h18
`define ADD_HL_DE 16'h19
`define LD_A_DE 16'h1A
`define DEC_DE 16'h1B
`define INC_E 16'h1C
`define DEC_E 16'h1D
`define LD_E_D8 16'h1E
`define RRA 16'h1F

module sm83_decoder (
    input [7:0] opcode,
    output reg [3:0] alu_op,
    output reg [2:0] dest_reg,
    output reg [2:0] src_reg,
    output reg use_imm8,
    output reg use_imm16,
    output reg jmp_en,
    output reg read_mem,
    output reg write_mem
);

always @(*) begin
    // Default Vals
    alu_op = 4'b0000;
    dest_reg = 3'b000;
    src_reg = 2'b00;
    use_imm16 = 1'b0;
    use_imm8 = 1'b0;
    jmp_en = 1'b0;
    read_mem = 1'b0;
    write_mem = 1'b0;

end

endmodule