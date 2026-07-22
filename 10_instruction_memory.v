module instruction_memory(

    input [31:0] address,
    input [1:0] task_id,

    output reg [31:0] instruction

);

always @(*)
begin

    case(task_id)

    // ------------------
    // TASK 0 PROGRAM
    // ------------------
    2'b00:
    begin
        case(address[31:2])

            0: instruction = 32'h00500093; // addi x1,x0,5
            1: instruction = 32'h00A00113; // addi x2,x0,10
            2: instruction = 32'h002081B3; // add x3,x1,x2
            default:
               instruction = 32'h00000013; // nop

        endcase
    end

    // ------------------
    // TASK 1 PROGRAM
    // ------------------
    2'b01:
    begin
        case(address[31:2])

            0: instruction = 32'h01400093; // addi x1,x0,20
            1: instruction = 32'h01E00113; // addi x2,x0,30
            2: instruction = 32'h002081B3; // add
            default:
               instruction = 32'h00000013;

        endcase
    end

    // ------------------
    // TASK 2 PROGRAM
    // ------------------
    2'b10:
    begin
        case(address[31:2])

            0: instruction = 32'h00100293;
            1: instruction = 32'h00000013;
            default:
               instruction = 32'h00000013;

        endcase
    end

    // ------------------
    // TASK 3 PROGRAM
    // ------------------
    2'b11:
    begin
        case(address[31:2])

            0: instruction = 32'h00200293;
            1: instruction = 32'h00000013;
            default:
               instruction = 32'h00000013;

        endcase
    end

    endcase

end

endmodule