module pc(

    input clk,
    input reset,
    
    // NEW: We need to know which task is running to give it the right PC
    input [1:0] task_id,

    input [31:0] next_pc,

    output [31:0] current_pc

);

// EXPANDED: An array of 4 separate Program Counters
reg [31:0] pc_array [0:3];

integer i;

// Instantly output the PC belonging to the currently selected task
assign current_pc = pc_array[task_id];

always @(posedge clk or posedge reset)
begin

    if(reset) begin
        // Reset all 4 Program Counters to 0
        for(i = 0; i < 4; i = i + 1)
            pc_array[i] <= 32'd0;
    end
    else begin
        // ONLY update the Program Counter for the task that is currently running!
        // The other 3 tasks are "frozen" and remember their exact spot.
        pc_array[task_id] <= next_pc;
    end

end

endmodule