module unlock_Timer #(parameter UNLOCK_CYCLES=10) (
    input CLK,
    input RST,
    input enable,
    output timer_done
);

    localparam counter_Width = ($clog2(UNLOCK_CYCLES) < 1) ? 1 : $clog2(UNLOCK_CYCLES);
    reg [(counter_Width-1):0] count = 0;

    assign timer_done = (count == UNLOCK_CYCLES-1);

    always@(posedge CLK or negedge RST) begin
        if(!RST) count <= 0;
        else if(!enable) count <= 0;
        else if(count < UNLOCK_CYCLES-1) count <= count + 1;
    end

endmodule