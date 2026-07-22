module task_dispatcher(

    input [1:0] selected_task,
    input task_valid,

    output reg [1:0] task_id

);

always @(*) begin

    if(task_valid)
        task_id = selected_task;
    else
        task_id = 2'b00;

end

endmodule