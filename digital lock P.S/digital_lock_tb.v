`timescale 1ns/1ps

module digital_lock_tb;

reg clk;
reg rst;
reg [3:0] digit;
reg enter;

wire unlocked;
wire wrong;

digital_lock uut (
    .clk(clk),
    .rst(rst),
    .digit(digit),
    .enter(enter),
    .unlocked(unlocked),
    .wrong(wrong)
);

// Clock generation
always #5 clk = ~clk;

// Task to enter one digit
task enter_digit;
    input [3:0] value;

    begin
        digit = value;
        enter = 1'b1;

        #10;

        enter = 1'b0;

        #10;
    end
endtask

initial
begin

    clk = 0;
    rst = 1;
    digit = 0;
    enter = 0;

    // Reset
    #10;
    rst = 0;

    // --------------------------------
    // Test 1: Correct Password 1234
    // --------------------------------

    $display("TEST 1: Correct Password");

    enter_digit(4'd1);
    enter_digit(4'd2);
    enter_digit(4'd3);
    enter_digit(4'd4);

    #20;

    // --------------------------------
    // Reset before next test
    // --------------------------------

    rst = 1;
    #10;
    rst = 0;

    // --------------------------------
    // Test 2: Wrong Password 1254
    // --------------------------------

    $display("TEST 2: Wrong Password");

    enter_digit(4'd1);
    enter_digit(4'd2);
    enter_digit(4'd5);
    enter_digit(4'd4);

    #20;

    $finish;

end

initial
begin
    $monitor(
        "Time=%0t | Digit=%d | Enter=%b | Unlocked=%b | Wrong=%b",
        $time,
        digit,
        enter,
        unlocked,
        wrong
    );
end

endmodule