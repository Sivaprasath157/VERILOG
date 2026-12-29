module tb_sr_ff;

    reg s, r;
    wire q, qb;

    sr_ff uut (
        .s(s),
        .r(r),
        .q(q),
        .qb(qb)
    );

    initial begin
        $dumpfile("sr_ff.vcd");
        $dumpvars(0, tb_sr_ff);

        s=0; r=0;
        #10;

        s=1; r=0;
        #10;

        s=0; r=0;
        #10;

        s=0; r=1;
        #10;

        s=0; r=0;
        #10;

        $finish;
    end

endmodule

