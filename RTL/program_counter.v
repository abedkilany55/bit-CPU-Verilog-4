module program_counter (
    input wire clk,
    input wire reset,
    input wire [3:0] next_pc,
    output reg [3:0] pc
);

always @(posedge clk) begin
    if (reset)
        pc <= 4'b0000;
    else
        pc <= next_pc;
end

endmodule
