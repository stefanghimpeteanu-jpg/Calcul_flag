`timescale 1ns / 1ps

module parity_bit(
        input logic [2:0] in0,
        output logic  out0
    );
    assign out0=(in0%2==0)?0:1;
endmodule
