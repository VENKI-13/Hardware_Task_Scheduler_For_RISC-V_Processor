module hardware_scheduler(
    input  [3:0] task_request,
    output reg [1:0] selected_task,
    output reg task_valid
);

always @(*) begin

    task_valid = 1'b1;

    // Highest Priority First
    if(task_request[3]) begin
        selected_task = 2'b11;
    end
    else if(task_request[2]) begin
        selected_task = 2'b10;
    end
    else if(task_request[1]) begin
        selected_task = 2'b01;
    end
    else if(task_request[0]) begin
        selected_task = 2'b00;
    end
    else begin
        selected_task = 2'b00;
        task_valid = 1'b0;
    end

end

endmodule