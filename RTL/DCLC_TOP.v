`include "digit_register.v"
`include "password_checker.v"
`include "attempt_counter.v"
`include "unlock_timer.v"
`include "fsm.v"

module DCLC(
    input CLK,
    input RST,
    input CLR,
    input [3:0] digit,
    input input_valid,
    output unlock,
    output lockout
);

    wire [15:0] password;
    wire [2:0] digCount;
    wire [1:0] failed_attempt;
    wire timer_en;
    wire match;
    wire attempt_done;
    wire timer_done;
    wire clear_entry;
    wire digCLR;
    wire digEN;

    assign digCLR = (CLR | clear_entry);
    assign digEN = (input_valid & ~lockout);


    digit_Register digReg(
        .CLK(CLK),
        .RST(RST),
        .CLR(digCLR),
        .digit(digit),
        .valid(digEN),
        .entered_password(password),
        .digit_count(digCount)
    );

    password_Checker #(
        .PASSWORD(16'h2715)
    ) passCheck(
        .entered_password(password),
        .password_match(match)
    );

    attempt_Counter attmptCount(
        .CLK(CLK),
        .RST(RST),
        .password_match(match),
        .attempt_done(attempt_done),
        .failed_attempt(failed_attempt),
        .locked_out(lockout)
    );

    unlock_Timer #(
        .UNLOCK_CYCLES(10)
    ) timer(
        .CLK(CLK),
        .RST(RST),
        .enable(timer_en),
        .timer_done(timer_done)
    );

    FSM fsm(
        .CLK(CLK),
        .RST(RST),
        .CLR(CLR),
        .digit_count(digCount),
        .password_match(match),
        .failed_attempt(failed_attempt),
        .timer_done(timer_done),
        .attempt_done(attempt_done),
        .unlock(unlock),
        .clear_entry(clear_entry),
        .timer_enable(timer_en)
    );

endmodule