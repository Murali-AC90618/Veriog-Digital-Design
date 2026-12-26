module encoder8to3
(
    input [7 : 0] data,
    output reg [2 : 0] y
);

    always @(*)
    begin
        case (data)
        8'b00000001 : y = 3'b000;
        8'b00000010 : y = 3'b001;
        8'b00000100 : y = 3'b010;
        8'b00001000 : y = 3'b011;
        8'b00010000 : y = 3'b100;
        8'b00100000 : y = 3'b101;
        8'b01000000 : y = 3'b110;
        8'b10000000 : y = 3'b111;
        endcase
    end

endmodule

module encoder8to3_tb();

    reg [7 : 0] data;
    wire [2 : 0] y;

    encoder8to3 E1(data, y);

    initial begin
        $dumpfile("Encoder8to3.vcd");
        $dumpvars(0, encoder8to3_tb);
    end

    initial begin
        $monitor("Time = %0t, data = %b| y = %b", $time, data, y);
        #10 data = 8'b00000001;
        #10 data = 8'b00000010;
        #10 data = 8'b00000010;
        #10 data = 8'b00000100;
        #10 data = 8'b00001000;
        #10 data = 8'b00010000;
        #10 data = 8'b00100000;
        #10 data = 8'b01000000;
        #10 data = 8'b10000000;
        #10 $finish;
        end

endmodule
