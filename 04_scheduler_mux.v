module scheduler_mux(
    input scheduler_select,

    input [1:0] sw_selected_task,
    input sw_task_valid,

    input [1:0] hw_selected_task,
    input hw_task_valid,

    output reg [1:0] selected_task,
    output reg task_valid
);

always @(*) begin

    if(scheduler_select) begin
        selected_task = hw_selected_task;
        task_valid    = hw_task_valid;
    end
    else begin
        selected_task = sw_selected_task;
        task_valid    = sw_task_valid;
    end

end

endmodule