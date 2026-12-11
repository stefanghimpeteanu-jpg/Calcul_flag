`timescale 1ns / 1ps

module testbench();
    logic dec_in;
    logic sel;
    logic [1:0] in0;
    logic [1:0] in1;
    logic [3:0] out_leds;
    
    top top_dut(.*);
    
    initial #100 $stop();
    initial begin
     dec_in=0;
     #30 dec_in=1;
    end
     initial begin
     sel=0;
     forever #15 sel=~sel;
    end
    initial begin
       in0=0;
       #10 in0=2;
       #5 in0=1;
       #20 in0=3;
       #5 in0=1;
       #5 in0=2;
       #5 in0=0;
    end
     initial begin
       in1=0;
       #10 in1=1;
       #5 in1=2;
       #20 in1=3;
       #5 in1=2;
       #5 in1=1;
       #5 in1=0;
    end
endmodule
