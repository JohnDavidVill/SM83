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

// Test Model
task automatic decoder_test (
    input [7:0] exp_opcode,
    output [3:0] exp_alu_op,
    output [2:0] exp_dest_reg,
    output [2:0] exp_src_reg,
    output exp_use_imm8,
    output exp_use_imm16,
    output exp_jmp_en,
    output exp_read_mem,
    output exp_write_mem
);

    begin
        // Apply Test Model

        // Placeholders:
        alu_op = 0;
        dest_reg = 0;
        src_reg = 0;
        use_imm8 = 0;
        use_imm16 = 0;
        jmp_en = 0;
        read_mem = 0;
        write_mem = 0;

        // Fill w/ Test Values:
        exp_opcode = alu_op;
        exp_dest_reg = dest_reg;
        exp_src_reg = src_reg;
        exp_use_imm8 = use_imm8;
        exp_use_imm16 = use_imm16;
        exp_jmp_en = jmp_en;
        exp_read_mem = read_mem;
        exp_write_mem = write_mem;
    end

endtask

// Self-Checking TB
integer errors = 0;
task automatic check_opcode(input [7:0] opcode);

reg [3:0] e_alu_op;
reg [2:0] e_dest_reg, e_src_reg;
reg e_use_imm8, e_use_imm16, e_jmp_en, e_read_mem, e_write_mem;

begin
    alu_op = exp_opcode;
    #1;

    decoder_test(
        opcode,
        e_alu_op,
        e_dest_reg,
        e_src_reg,
        e_use_imm8,
        e_use_imm16,
        e_jmp_en,
        e_read_mem,
        e_write_mem
    );

end  

endtask

endmodule