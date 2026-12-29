module sr_ff(input s,r,output q,qb);
assign q = ~(qb|s);
assign qb = ~(q|r);
endmodule
