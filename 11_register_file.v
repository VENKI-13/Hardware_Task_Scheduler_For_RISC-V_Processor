module register_file(

    input clk,

    input reg_write,
    
    // NEW: We need to know which task is currently running
    input [1:0] task_id, 

    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,

    input [31:0] write_data,

    output [31:0] read_data1,
    output [31:0] read_data2

);

// EXPANDED: 128 registers total (4 tasks * 32 registers each)
reg [31:0] registers [0:127];

integer i;

initial
begin
    // Initialize all 128 registers to 0
    for(i = 0; i < 128; i = i + 1)
        registers[i] = 32'd0;
end

// Concatenate task_id (2 bits) and register address (5 bits) 
// to create a unique 7-bit address for each task's registers
assign read_data1 = registers[{task_id, rs1}];
assign read_data2 = registers[{task_id, rs2}];

always @(posedge clk)
begin

    // Write to the specific task's register bank
    if(reg_write && (rd != 0))
        registers[{task_id, rd}] <= write_data;
        
    // Ensure register 0 is strictly hardwired to 0 for the current task
    registers[{task_id, 5'd0}] <= 32'd0;

end

endmodule