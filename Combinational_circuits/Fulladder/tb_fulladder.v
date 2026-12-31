module tb_fulladder;

reg a,b,cin;
wire s,c;

fulladder dut(.a(a),.b(b),.cin(cin),.s(s),.c(c));

initial begin

$dumpfile("fulladder.vcd");
$dumpvars(0,tb_fulladder);

a=0; b=0; cin=0;
#5 a=0; b=0; cin=1;
#5 a=0; b=1; cin=0;
#5 a=0; b=1; cin=1;
#5 a=1; b=0; cin=0;
#5 a=1; b=0; cin=1;
#5 a=1; b=1; cin=0;
#5 a=1; b=1; cin=1;

#5 $finish;

end
endmodule








