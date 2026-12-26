module comp_4bit #(parameter x = 4)
(
    input [x - 1 : 0] A, B,
    output A_eq_B, A_gt_B, B_gt_A
);

    assign A_eq_B = (A == B);
    assign A_gt_B = (A > B);
    assign B_gt_A = (A < B);

endmodule

module comp_2bit_tb();

    reg [3 : 0] a, b;
    wire a_eq_b, a_gt_b, b_gt_a;

    comp_2bit #(4) C1(.A(a), .B(b), .A_eq_B(a_eq_b), .A_gt_B(a_gt_b), .B_gt_A(b_gt_a)); 

    initial begin
        $dumpfile("comp_2bit.vcd");
        $dumpvars(0, comp_2bit_tb);
    end

    initial begin
        $monitor("Time = %0t, A = %b| B = %b| A = B = %b| A > B = %b| A < B = %b", $time, a, b, a_eq_b, a_gt_b, b_gt_a);
        a = 4'b0000; b = 4'b0000;
        #10 a = 4'b0001; b = 4'b0010;
        #10 a = 4'b0011; b = 4'b0100;
        #10 a = 4'b0101; b = 4'b0110;
        #10 a = 4'b0111; b = 4'b1000;
        #10 a = 4'b1001; b = 4'b1010;
        #10 a = 4'b1011; b = 4'b1100;
        #10 a = 4'b1101; b = 4'b1110;
        #10 a = 4'b1111; b = 4'b0000;
        #10 $finish;
    end

endmodule

