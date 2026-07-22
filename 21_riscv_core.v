module riscv_core(
    input clk,
    input reset,

    input [1:0] selected_task,
    input task_valid,

    output reg led0,
    output reg led1,
    output reg [3:0] seven_seg_value
);

    // ---------------------------------------------------------
    // 1. Program Counter & Instruction Fetch
    // ---------------------------------------------------------
    wire [31:0] current_pc, next_pc;
    wire [31:0] instruction;

    // Only advance the PC if the task is valid
    wire clk_en = clk & task_valid;

    pc PC_MODULE (
        .clk(clk_en),
        .reset(reset),
        .task_id(selected_task),
        .next_pc(next_pc),
        .current_pc(current_pc)
    );

    pc_adder PC_ADD (
        .current_pc(current_pc),
        .next_pc(next_pc)
    );

    instruction_memory IMEM (
        .address(current_pc),
        .task_id(selected_task),
        .instruction(instruction)
    );

    // ---------------------------------------------------------
    // 2. Instruction Decode & Control Unit
    // ---------------------------------------------------------
    wire [6:0] opcode = instruction[6:0];
    wire [4:0] rs1    = instruction[19:15];
    wire [4:0] rs2    = instruction[24:20];
    wire [4:0] rd     = instruction[11:7];

    wire RegWrite, ALUSrc, MemRead, MemWrite, MemToReg;
    wire [3:0] ALUControl;

    control_unit CU (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemToReg(MemToReg),
        .ALUControl(ALUControl)
    );

    wire [31:0] imm_out;
    imm_gen IMM_GEN (
        .instruction(instruction),
        .imm_out(imm_out)
    );

    // ---------------------------------------------------------
    // 3. Register File (Multi-Context) & ALU Execution
    // ---------------------------------------------------------
    wire [31:0] read_data1, read_data2;
    wire [31:0] writeback_data;

    register_file REG_FILE (
        .clk(clk_en),
        .reg_write(RegWrite),
        .task_id(selected_task),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(writeback_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    wire [31:0] alu_input_b;
    alu_src_mux ALU_MUX (
        .reg_data(read_data2),
        .imm_data(imm_out),
        .ALUSrc(ALUSrc),
        .alu_input(alu_input_b)
    );

    wire [31:0] alu_result;
    wire zero;
    alu ALU_UNIT (
        .a(read_data1),
        .b(alu_input_b),
        .alu_control(ALUControl),
        .result(alu_result),
        .zero(zero)
    );

    // ---------------------------------------------------------
    // 4. Data Memory & Writeback
    // ---------------------------------------------------------
    wire [31:0] memory_read_data;

    data_memory DMEM (
        .clk(clk_en),
        .MemRead(MemRead),
        .MemWrite(MemWrite && (alu_result < 32'h0000_0100)), // Protect IO addresses
        .address(alu_result),
        .write_data(read_data2),
        .read_data(memory_read_data)
    );

    writeback_mux WB_MUX (
        .alu_result(alu_result),
        .memory_data(memory_read_data),
        .MemToReg(MemToReg),
        .writeback_data(writeback_data)
    );

    // ---------------------------------------------------------
    // 5. Memory-Mapped I/O (Basys 3 Hardware Interface)
    // ---------------------------------------------------------
    // Let's reserve specific RAM addresses so your RISC-V code 
    // can write to the physical Basys 3 board components!
    always @(posedge clk or posedge reset) begin
        if(reset) begin
            led0 <= 1'b0;
            led1 <= 1'b0;
            seven_seg_value <= 4'd0;
        end
        else if (task_valid && MemWrite) begin
            // If RISC-V writes to address 0x100, turn on LED 0
            if (alu_result == 32'h0000_0100) led0 <= read_data2[0];
            
            // If RISC-V writes to address 0x104, turn on LED 1
            if (alu_result == 32'h0000_0104) led1 <= read_data2[0];
            
            // If RISC-V writes to address 0x108, update 7-segment display
            if (alu_result == 32'h0000_0108) seven_seg_value <= read_data2[3:0];
        end
    end

endmodule