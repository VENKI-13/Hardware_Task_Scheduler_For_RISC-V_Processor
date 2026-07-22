module control_unit(

    input [6:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg MemToReg,

    output reg [3:0] ALUControl

);

always @(*)
begin

    // Default values

    RegWrite  = 1'b0;
    ALUSrc    = 1'b0;
    MemRead   = 1'b0;
    MemWrite  = 1'b0;
    MemToReg  = 1'b0;
    ALUControl = 4'b0000;

    case(opcode)

        // R-Type (ADD)

        7'b0110011:
        begin
            RegWrite  = 1'b1;
            ALUSrc    = 1'b0;
            ALUControl = 4'b0000; // ADD
        end

        // ADDI

        7'b0010011:
        begin
            RegWrite  = 1'b1;
            ALUSrc    = 1'b1;
            ALUControl = 4'b0000; // ADD
        end

        // LOAD

        7'b0000011:
        begin
            RegWrite  = 1'b1;
            ALUSrc    = 1'b1;
            MemRead   = 1'b1;
            MemToReg  = 1'b1;
            ALUControl = 4'b0000;
        end

        // STORE

        7'b0100011:
        begin
            ALUSrc    = 1'b1;
            MemWrite  = 1'b1;
            ALUControl = 4'b0000;
        end

        default:
        begin
            RegWrite  = 1'b0;
        end

    endcase

end

endmodule