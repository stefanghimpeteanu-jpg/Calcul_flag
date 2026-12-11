`timescale 1ns / 1ps

module and_gate(
       input logic in0,in1,
       output logic out0
    );
    assign out0=in0&in1;
endmodule
