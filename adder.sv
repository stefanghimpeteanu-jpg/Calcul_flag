`timescale 1ns / 1ps

module adder(
       input logic [1:0] in0,in1,
       output logic [2:0] out0
    );
    assign out0=in0+in1;
endmodule
