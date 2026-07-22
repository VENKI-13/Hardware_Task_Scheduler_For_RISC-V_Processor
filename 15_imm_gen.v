module imm_gen(

    input [31:0] instruction,

    output reg [31:0] imm_out

);

wire [6:0] opcode;

assign opcode = instruction[6:0];

always @(*) begin

    case(opcode)

        // I-Type (ADDI, LW)
        7'b0010011,
        7'b0000011:
        begin
            imm_out = {{20{instruction[31]}},
                       instruction[31:20]};
        end

        // S-Type (SW)
        7'b0100011:
        begin
            imm_out = {{20{instruction[31]}},
                       instruction[31:25],
                       instruction[11:7]};
        end

        default:
        begin
            imm_out = 32'd0;
        end

    endcase

end

endmodule