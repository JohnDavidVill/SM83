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

    // Opcodes from: https://www.pastraiser.com/cpu/gameboy/gameboy_opcodes.html
    case(opcode)

        16'h0: begin
            $display("NOP");
        end

        16'h01: begin
            $display("LD BC n16");
        end

        16'h02: begin
            $display("LD [BC] A");
        end

        16'h03: begin
            $display("INC BC");
        end

        16'h04: begin
            $display("INC B");
        end

        16'h05: begin
            $display("DEC B");
        end

        16'h06: begin
            $display("LD B, d8");
        end

        16'h07: begin
            $display("RLCA");
        end

        16'h08: begin
            $display("LD (a16),SP");
        end

        16'h09: begin
            $display("ADD HL, BC");
        end

        16'h0A: begin
            $display("ADD, H, (BC)");
        end

        16'h0B: begin
            $display("DEC BC");
        end

        16'h0C: begin
            $display("INC C");
        end

        16'h0D: begin
            $display("DEC C");
        end

        16'h0E: begin
            $display("LD C, d8");
        end

        16'h0F: begin
            $display("RRCA");
        end

    endcase

end

endmodule