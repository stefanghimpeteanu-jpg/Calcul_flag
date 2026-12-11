`timescale 1ns / 1ps

module overflow_detect(
      input logic [2:0] in0,
       output logic  out0
    );
    assign out0=(in0[2]==1)?1:0;
endmodule
