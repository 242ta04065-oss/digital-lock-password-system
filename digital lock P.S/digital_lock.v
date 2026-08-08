module digital_lock(
    input clk,
    input rst,
    input [3:0] digit,
    input enter,

    output reg unlocked,
    output reg wrong
);

reg [2:0] state;

parameter S0 = 3'd0;
parameter S1 = 3'd1;
parameter S2 = 3'd2;
parameter S3 = 3'd3;
parameter S4 = 3'd4;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        state    <= S0;
        unlocked <= 1'b0;
        wrong    <= 1'b0;
    end

    else
    begin
        wrong <= 1'b0;

        if (enter)
        begin
            case (state)

                // First digit
                S0:
                begin
                    if (digit == 4'd1)
                        state <= S1;
                    else
                    begin
                        state <= S0;
                        wrong <= 1'b1;
                    end
                end

                // Second digit
                S1:
                begin
                    if (digit == 4'd2)
                        state <= S2;
                    else
                    begin
                        state <= S0;
                        wrong <= 1'b1;
                    end
                end

                // Third digit
                S2:
                begin
                    if (digit == 4'd3)
                        state <= S3;
                    else
                    begin
                        state <= S0;
                        wrong <= 1'b1;
                    end
                end

                // Fourth digit
                S3:
                begin
                    if (digit == 4'd4)
                    begin
                        state <= S4;
                        unlocked <= 1'b1;
                    end
                    else
                    begin
                        state <= S0;
                        wrong <= 1'b1;
                    end
                end

                // Unlocked state
                S4:
                begin
                    unlocked <= 1'b1;
                    state <= S4;
                end

                default:
                    state <= S0;

            endcase
        end
    end
end

endmodule