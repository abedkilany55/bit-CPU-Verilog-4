module instruction_memory (
    input wire [3:0] address,
    output wire [11:0] instruction
);

reg [11:0] rom [0:15];
integer i;

initial begin

    for (i = 0; i < 16; i = i + 1)
        rom[i] = 12'b1111_0000_0000;

    // MOVI R1, 5
    rom[0] = 12'b0100_01_0101_00;

    // MOVI R2, 3
    rom[1] = 12'b0100_10_0011_00;

    // ADD R3, R1, R2
    rom[2] = 12'b0000_11_01_10_00;

    // STORE R3, RAM[0]
    rom[3] = 12'b0011_11_0000_00;

    // SUB R3, R1, R2
    rom[4] = 12'b0001_11_01_10_00;

    // AND R3, R1, R2
    rom[5] = 12'b0101_11_01_10_00;

    // OR R3, R1, R2
    rom[6] = 12'b0110_11_01_10_00;

    // XOR R3, R1, R2
    rom[7] = 12'b0111_11_01_10_00;

    // NOT R3, R1
    rom[8] = 12'b1000_11_01_00_00;

    // LOAD R3, RAM[0]
    rom[9] = 12'b0010_11_0000_00;

    // MOVI R0, 12
    rom[10] = 12'b0100_00_1100_00;

    // STORE R0, GPIO Direction
    rom[11] = 12'b0011_00_0101_00;

    // STORE R3, GPIO Data
    rom[12] = 12'b0011_11_0100_00;

    // LOAD R2, GPIO Input
    rom[13] = 12'b0010_10_0110_00;

    // jump to address 2 
    rom[14] = 12'b1001_0010_0000;
    rom[15] = 12'b1111_0000_0000;

end

assign instruction = rom[address];

endmodule
