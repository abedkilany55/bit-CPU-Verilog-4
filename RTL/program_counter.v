module program_counter (
    input wire clk,
    input wire reset,
    input wire jump,
    input wire [3:0] jump_adderss,
    output reg [3:0] pc
);

always @(posedge clk) begin
    if (reset)
        pc <= 4'b0000;
    else if (jump)
        pc<=jump_address;
    else
        pc <= pc + 1'b1;
        
end

endmodule
