`timescale 1ns/1ps
`default_nettype none

module tb_decoder;

reg opcode;
wire [3:0] alu_op,
wire [2:0] dest_reg,
wire [2:0] src_reg,
wire use_imm8,
wire use_imm16,
wire jmp_en,
wire read_mem,
wire write_mem

decoder dut(

);

endmodule