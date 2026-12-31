module tb_halfadder;
reg a,b;
wire s,c;
halfadder uut(.a(a),.b(b),.c(c),.s(s));
initial begin
$dumpfile("halffadder.vcd");
$dumpvars(0,tb_halfadder); 
a=0;b=0;
#5 a=0;b=1;
#5 a=1;b=0;
#5 a=1;b=1;
#20 $finish;
end
endmodule


