module digit_Register(
    input CLK,
    input RST,
    input [3:0] digit,
    input valid,
    input CLR,
    output reg [15:0] entered_password,
    output reg [2:0] digit_count
);

    always@(posedge CLK or negedge RST) begin
        if(!RST) begin
            entered_password <= 16'b0;
            digit_count = 3'b0;
        end
        else if(CLR) begin
            entered_password <= 16'b0;
            digit_count <= 3'b0;
        end
        else if(valid && digit_count < 4) begin
            entered_password <= {entered_password[11:0], digit};
            digit_count <= digit_count + 1;
        end
    end

endmodule