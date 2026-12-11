`timescale 1ns / 1ps

module decoder(
       input logic in0,
       output logic out0,out1
    );
    assign {out1,out0}=1<<in0;
endmodule
