module program_counter (
    input wire clk,
    input wire reset,
    output reg [3:0] pc
);

always @(posedge clk) begin
    if (reset)
        pc <= 4'b0000;
    else
        pc <= pc + 1'b1;
end

endmodule
