module task_executor(

    input clk,
    input reset,

    input [1:0] selected_task,
    input task_valid,

    output reg led0,
    output reg led1,

    output reg [3:0] seven_seg_value

);

reg [23:0] counter;

always @(posedge clk or posedge reset)
begin

    if(reset)
    begin
        counter <= 24'd0;

        led0 <= 1'b0;
        led1 <= 1'b0;

        seven_seg_value <= 4'd0;
    end

    else
    begin

        counter <= counter + 1;

        if(task_valid)
        begin

            case(selected_task)

                // Task 0
                2'b00:
                begin
                    led0 <= counter[23];
                end

                // Task 1
                2'b01:
                begin
                    led1 <= counter[23];
                end

                // Task 2
                2'b10:
                begin
                    seven_seg_value <= 4'd1;
                end

                // Task 3
                2'b11:
                begin
                    seven_seg_value <= 4'd2;
                end

            endcase

        end

    end

end

endmodule
