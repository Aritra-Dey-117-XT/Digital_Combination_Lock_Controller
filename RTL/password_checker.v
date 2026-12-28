module password_Checker #(parameter PASSWORD=16'h1234) (
    input [15:0] entered_password,
    output password_match
);

    assign password_match = (entered_password == PASSWORD);

endmodule