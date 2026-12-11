`timescale 1ns / 1ps

module mux2_3b(
         input logic [2:0] in0,in1,
         input logic sel,
         output logic [2:0] out0
    );
    assign out0=sel?in1:in0;
endmodule
