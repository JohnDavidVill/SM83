`timescale 1ns/1ps
`default_nettype none

module tb_decoder;

// Specify Regs and Wires
reg opcode;
wire [3:0] alu_op,
wire [2:0] dest_reg,
wire [2:0] src_reg,
wire use_imm8,
wire use_imm16,
wire jmp_en,
wire read_mem,
wire write_mem

// DUT
decoder dut(
    .opcode(opcode)
    .alu_op(alu_op),
    .dest_reg(dest_reg),
    .src_reg(src_reg),
    .use_imm8(use_imm8),
    .use_imm16(use_imm16),
    .jmp_en(jmp_en),
    .read_mem(read_mem),
    .write_mem(write_mem)
);

initial begin
    $dumpfile("tb_decoder.vcd")
    $dumpvars(0, tb_decoder)
end



endmodule