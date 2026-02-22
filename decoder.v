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

`define JR_NZ_R8 16'h20
`define LD_HL_D16 16'h21
`define LD_HL+BA 16'h22
`define INC_HL 16'h23
`define INC_H 16'h24
`define DEC_H 16'h25
`define LD_H_D8 16'h26
`define DAA 16'h27
`define JR_Z_R8 16'h28
`define ADD_HL_HL 16'h29
`define LD_A_HL+ 16'h2A
`define DEC_HL 16'h2B
`define INC_L 16'h2C
`define DEC_L 16'h2D
`define LD_L_D8 16'h2E
`define RRA 16'h2F

// 0x3x


// 0x4x


// 0x5x


// 0x6x


// 0x7x


// 0x8x
`define ADD_A_B 16'h80
`define ADD_A_C 16'h81
`define ADD_A_D 16'h82
`define ADD_A_E 16'h83
`define ADD_A_H 16'h84
`define ADD_A_L 16'h85
`define ADD_A_HL 16'h86
`define ADD_A_A 16'h87
`define ADC_A_B 16'h88
`define ADC_A_C 16'h89
`define ADC_A_D 16'h8A
`define ADC_A_E 16'h8B
`define ADC_A_H 16'h8C
`define ADC_A_L 16'h8D
`define ADC_A_HL 16'h8E
`define ADC_A_A 16'h8F

// 0x9x
`define SUB_B 16'h90
`define SUB_C 16'h91
`define SUB_D 16'h92
`define SUB_E 16'h93
`define SUB_H 16'h94
`define SUB_L 16'h95
`define SUB_HL 16'h96
`define SUB_A 16'h97
`define SBC_A_B 16'h98
`define SBC_A_C 16'h99
`define SBC_A_D 16'h9A
`define SBC_A_E 16'h9B
`define SBC_A_H 16'h9C
`define SBC_A_L 16'h9D
`define SBC_A_HL 16'h9E
`define SBC_A_A 16'h9F

// 0xAx
`define AND_B 16'hA0
`define AND_C 16'hA1
`define AND_D 16'hA2
`define AND_E 16'hA3
`define AND_H 16'hA4
`define AND_L 16'hA5
`define AND_HL 16'hA6
`define AND_A 16'hA7
`define XOR_B 16'hA8
`define XOR_C 16'hA9
`define XOR_D 16'hAA
`define XOR_E 16'hAB
`define XOR_H 16'hAC
`define XOR_L 16'hAD
`define XOR_HL 16'hAE
`define XOR_A 16'hAF

// 0xBx
`define OR_B 16'hB0
`define OR_C 16'hB1
`define OR_D 16'hB2
`define OR_E 16'hB3
`define OR_H 16'hB4
`define OR_L 16'hB5
`define OR_HL 16'hB6
`define OR_A 16'hB7
`define CP_B 16'hB8
`define CP_C 16'hB9
`define CP_D 16'hBA
`define CP_E 16'hBB
`define CP_H 16'hBC
`define CP_L 16'hBD
`define CP_HL 16'hBE
`define CP_A 16'hBF

// 0xCx


// 0xDx


// 0xEx


// 0xFx



module sm83_decoder (
    input [7:0] opcode_pi,
    output reg [3:0] alu_op_po,
    output reg [2:0] dest_reg_po,
    output reg [2:0] src_reg_po,
    output reg use_imm8_po,
    output reg use_imm16_po,
    output reg jmp_en_po,
    output reg read_mem_po,
    output reg write_mem_po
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