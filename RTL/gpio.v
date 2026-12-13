module gpio (
    input wire clk,
    input wire reset,

    input wire write_enable,
    input wire [1:0] address,
    input wire [3:0] write_data,

    input wire [3:0] gpio_in,
    output wire [3:0] gpio_out,
    output wire [3:0] gpio_oe,

    output reg [3:0] read_data
);

    reg [3:0] data_reg;
    reg [3:0] dir_reg;

    reg [3:0] input_meta;
    reg [3:0] input_sync;

    // Input synchronization
    always @(posedge clk) begin
        if (reset) begin
            input_meta <= 4'b0000;
            input_sync <= 4'b0000;
        end
        else begin
            input_meta <= gpio_in;
            input_sync <= input_meta;
        end
    end

    // Register write
    always @(posedge clk) begin
        if (reset) begin
            data_reg <= 4'b0000;
            dir_reg  <= 4'b0000;
        end
        else if (write_enable) begin
            case (address)
                2'b00: data_reg <= write_data;
                2'b01: dir_reg  <= write_data;
                default: begin
                end
            endcase
        end
    end

    // Register read
    always @(*) begin
        case (address)
            2'b00: read_data = data_reg;
            2'b01: read_data = dir_reg;
            2'b10: read_data = input_sync;
            default: read_data = 4'b0000;
        endcase
    end

    // GPIO outputs
    assign gpio_out = data_reg;
    assign gpio_oe  = dir_reg;

endmodule
