`timescale 1ns / 1ps

module top(
       input logic dec_in,sel,
       input logic [1:0] in0,in1,
       output logic [3:0] out_leds
    );
    logic w0,w1,w2,w3,w5,w6;
    logic [2:0] w4;
    decoder d0(
       .in0(dec_in),
       .out0(w0),
       .out1(w1)
    );
    compute_block c0(
       .in0(in0),
       .in1(in1),
       .sel(sel),
       .out0(w4)
    );
    parity_bit p0(
       .in0(w4),
       .out0(w2)
    );
    parity_nr_ones p1(
       .in0(w4),
       .out0(w3)
    );
    overflow_detect o_0(
       .in0(w4),
       .out0(w5)
    );
    comparator_eq c_0(
       .in0(0),
       .in1(w4),
       .out0(w6)
    );
    and_gate a_0(
       .in0(w0),
       .in1(w2),
       .out0(out_leds[0])
    );
     and_gate a_1(
       .in0(w0),
       .in1(w3),
       .out0(out_leds[1])
    );
     and_gate a_2(
       .in0(w1),
       .in1(w5),
       .out0(out_leds[2])
    );
     and_gate a_3(
       .in0(w1),
       .in1(w6),
       .out0(out_leds[3])
    );
endmodule
