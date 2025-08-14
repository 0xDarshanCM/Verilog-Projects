`include "/home/darshan/Desktop/Projects/Verilog/seven_seg_disp/seven_seg_disp.v"

module seven_seg_disp_tb;
    reg [3:0] disp;
    wire [6:0] seg_out;
    reg [3:0] i;
    seven_seg_disp uut (
        .digit(disp),
        .seg(seg_out)
    );
    initial begin
        disp = 4'b0000;
    end
    initial begin
        // Test all digits from 0 to 9
        for (i = 0; i < 10; i = i + 1) begin
            #5 disp = i;
            #10;
        end
        
        // Test an invalid input
        disp = 4'b1111;
        #10;
    end
    initial begin
        $dumpfile("seven_seg_disp_tb.vcd");
        $dumpvars(0, seven_seg_disp_tb);
    end

endmodule
