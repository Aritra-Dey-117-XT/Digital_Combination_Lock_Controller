module attempt_Counter(
    input CLK,
    input RST,
    input password_match,
    input attempt_done,
    output reg [1:0] failed_attempt,
    output locked_out
);

    assign locked_out = (failed_attempt == 3);

    always@(posedge CLK or negedge RST) begin
        if(!RST) begin
            failed_attempt <= 2'b0;
        end
        else if(attempt_done) begin
            if(password_match) failed_attempt <= 0;
            else if(failed_attempt < 3) failed_attempt <= failed_attempt + 1;
        end
    end

endmodule