module highest_1
(
    input [7 : 0] data,
    output reg [3 : 0] count
);

    integer k;

    always @(*)
    begin
        count = 0;

        for(k = 0; k < 8; k = k + 1)
        begin
            if(data[k] == 1)
            begin
                count = count + 1;
            end
        end
    end
endmodule

module highest_1_tb();

    reg [7 : 0] data;
    wire [3 : 0] count;

    highest_1 H1(data, count);

    initial begin
        $dumpfile("highest.vcd");
        $dumpvars(0, highest_1_tb);
    end

    initial begin
        $monitor("Time = %0t, data = %b| count = %b", $time, data, count);
        data = 8'b1011_1001;
        #10 data = 8'b1011_1001;
        #10 data = 8'b0001_1001;
        #10 data = 8'b1011_0001;
        #10 data = 8'b1111_1001;
        #10 data = 8'b1011_1111;
        #10 data = 8'b1101_1001;
        #10 data = 8'b0001_1001;
        #10 data = 8'b1111_1111;
        #10 data = 8'b0000_0000;
        #10 $finish;
    end

endmodule