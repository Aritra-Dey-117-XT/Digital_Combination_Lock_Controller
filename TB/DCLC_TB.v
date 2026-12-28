`timescale 1us/1ns
`include "../DCLC_TOP.v"

module DCLC_TB;

    localparam CLK_PERIOD = 10;

    reg CLK, RST, CLR, input_valid;
    reg [3:0] digit;
    wire unlock, lockout;

    always #(CLK_PERIOD/2) CLK = ~CLK;

    initial begin
        $dumpfile("DCLC.vcd");
        $dumpvars(0, DCLC_TB);

        initialise();
        reset();

        enter(16'h1234);
        enter(16'h1418);
        enter(16'h5254);
        enter(16'h0556);
        enter(16'h1105);
        reset();

        enter(16'h2715);
        enter(16'h1234);
        clear();

        enter(16'h1234);
        enter(16'h2715); //unlock
        enter(16'h1234);
        enter(16'h1234);
        enter(16'h1234);
        enter(16'h1234);
        enter(16'h1234);
        enter(16'h1234);
        reset();

        $stop;
    end

    initial begin
        $monitor(
            "T=%0t State=%0d Count=%0d Failed=%0d Digit=%h Unlock=%b Lockout=%b",
            $time,
            dclc.fsm.curr,
            dclc.digCount,
            dclc.failed_attempt,
            digit,
            unlock,
            lockout
        );
    end

    task initialise;
        begin
            CLK = 0;
            RST = 1;
            CLR = 0;
            input_valid = 0;
            digit = 4'b0;
        end
    endtask

    task reset;
        begin
            RST = 0;
            #CLK_PERIOD RST = 1;
        end
    endtask

    task clear;
        begin
            CLR = 1;
            #CLK_PERIOD CLR = 0;
        end
    endtask

    task enter(input [15:0] password);
        integer i;
        reg [15:0] temp;
        begin
            #CLK_PERIOD;
            temp = password;
            input_valid = 1;
            for(i=0; i<4; i=i+1) begin
                digit = temp[15:12];
                temp = {temp[11:0], 4'b0};
                #CLK_PERIOD;
            end
            input_valid = 0;
            #CLK_PERIOD;
        end
    endtask

    DCLC dclc(
        .RST(RST),
        .CLK(CLK),
        .CLR(CLR),
        .digit(digit),
        .input_valid(input_valid),
        .unlock(unlock),
        .lockout(lockout)
    );

endmodule