module FSM(
    input CLK,
    input RST,
    input CLR,
    input [2:0] digit_count,
    input password_match,
    input [1:0] failed_attempt,
    input timer_done,
    output reg attempt_done,
    output reg unlock,
    output reg clear_entry,
    output reg timer_enable
);

    reg [1:0] curr, next;

    localparam  [1:0]   LOCKED      = 0,
                        CHECK       = 1,
                        UNLOCKED    = 2,
                        LOCKOUT     = 3;

    always@(posedge CLK or negedge RST) begin
        if(!RST) curr <= LOCKED;
        else curr <= next;
    end

    always@(*) begin

        attempt_done = 0;
        unlock = 0;
        clear_entry = 0;
        timer_enable = 0;
        next = curr;

        case(curr)
            LOCKED: begin
                if(digit_count == 4) next = CHECK;
            end
            CHECK: begin
                attempt_done = 1;
                clear_entry = 1;
                next = (password_match) ? UNLOCKED : (failed_attempt == 2) ? LOCKOUT : LOCKED;
            end
            UNLOCKED: begin
                unlock = 1;
                timer_enable = 1;
                if(CLR || timer_done) next = LOCKED;
            end
            LOCKOUT: begin
                next = LOCKOUT;
            end
            default: next = LOCKED;
        endcase
    end

endmodule