`timescale 1ns/1ps
module alu_tb;

   reg[3:0] a,b;
   reg[2:0] alu_op;
   wire[3:0] result;

   reg[3:0] expected;
   integer i , j , k;
   integer passed, failed;

  alu dut (
     .a(a),
     .b(b),
     .alu_op(alu_op),
     .result(result)
);
  initial begin
     passed = 0;
     failed = 0;

  for (k = 0; k <8; k= k+1)begin
      for (i = 0; i<16; i = i+1)begin
          for (j = 0 ; j<16; j= j+1)begin

 a = i;
 b = j;
 alu_op = k; 

  case (alu_op)
    3'b000: expected = a + b;
    3'b001: expected = a - b;
    3'b010: expected = a & b;
    3'b011: expected = a | b;
    3'b100: expected = a ^ b;
    3'b101: expected = ~a;
    defaulte: expected = 4'b0000;
endcase

#10;
if(result === expected) begin
passed = passed +1;
end
else begin
failed = failed +1;
$display("faile op=%b a=%b b=%b expected=%b actual=%b",alu_op ,a ,b, expected , result);
end
end
end
end
$display("total testes = %0d",passed+failed);
$display("passed= %0d" , passed);
$display("failed = %0d",failed);

$finish;
end
endmodule
