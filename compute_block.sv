`timescale 1ns / 1ps

module compute_block(
     input logic [1:0] in0,in1,
     input logic sel,
     output logic [2:0] out0
    );
    logic [2:0] w0,w1;
    
    adder a0(
        .in0(in0),
        .in1(in1),
        .out0(w0)
    );
    
    special s0(
        .in0(in0),
        .in1(in1),
        .out0(w1)
    );
    
    mux2_3b mux0(
        .in0(w0),
        .in1(w1),
        .sel(sel),
        .out0(out0)
    );
endmodule
