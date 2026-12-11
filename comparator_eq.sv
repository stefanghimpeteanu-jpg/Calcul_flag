`timescale 1ns / 1ps

module comparator_eq(
      input logic [2:0] in0,in1,
      output logic out0
    );
    assign out0=(in0==in1);
endmodule
