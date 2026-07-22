module performance_counter(

    input clk,
    input reset,

    input start_count,
    input stop_count,

    output reg [31:0] cycle_count

);

reg counting;
reg start_detected;

always @(posedge clk or posedge reset)
begin

    if(reset)
    begin
        cycle_count    <= 32'd0;
        counting       <= 1'b0;
        start_detected <= 1'b0;
    end
    else
    begin

        // Start counting once
        if(start_count && !start_detected)
        begin
            cycle_count    <= 32'd0;
            counting       <= 1'b1;
            start_detected <= 1'b1;
        end

        // Count every clock while counting is enabled
        if(counting)
        begin
            cycle_count <= cycle_count + 1;
        end

        // Stop counting
        if(stop_count && counting)
        begin
            counting <= 1'b0;

            $display("==================================");
            $display("Simulation Time : %0t ns", $time);
            $display("Cycle Count     : %0d", cycle_count + 1);
            $display("==================================");
        end

        // Ready for next measurement
        if(!start_count)
        begin
            start_detected <= 1'b0;
        end

    end

end

endmodule