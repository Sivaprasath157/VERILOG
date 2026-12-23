module tb_and_gate;
input reg a,b;
output wire y;
and_gate uut(.a(a),.b(b), .y(y));
initial begin
a = 0;
b = 0;
#15 $finish;
end
always #2 a = ~a;
always #3 b = ~b;
endmodule
