`timescale 1ns / 1ps

module parity_nr_ones(
       input logic [2:0] in0,
        output logic  out0
    );
    assign out0=((in0[0]+in0[1]+in0[2])%2==1)?1:0;
endmodule
