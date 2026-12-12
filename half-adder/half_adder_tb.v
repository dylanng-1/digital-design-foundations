module top_module;
    reg a, b;
    wire sum, carry;

    half_adder dut (.a(a), .b(b), .sum(sum), .carry(carry));

    initial begin
        a = 1'b0; b = 1'b0;
        #1;
        if (sum === 1'b0 && carry === 1'b0)
            $display("PASS: a=0 b=0");
        else
            $display("FAIL: a=0 b=0");

        a = 1'b0; b = 1'b1;
        #1;
        if (sum === 1'b1 && carry === 1'b0)
            $display("PASS: a=0 b=1");
        else
            $display("FAIL: a=0 b=1");

        a = 1'b1; b = 1'b0;
        #1;
        if (sum === 1'b1 && carry === 1'b0)
            $display("PASS: a=1 b=0");
        else
            $display("FAIL: a=1 b=0");

        a = 1'b1; b = 1'b1;
        #1;
        if (sum === 1'b0 && carry === 1'b1)
            $display("PASS: a=1 b=1");
        else
            $display("FAIL: a=1 b=1");
        $finish;
    end
endmodule
