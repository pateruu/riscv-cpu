module if_stage(
  input clock,
  input reset,
  output reg [31:0] pc, //Program counter
  output [31:0] instr //Instruction from imem (word)
);

////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - Instantiations - - - - - - - - - - - - - - //
////////////////////////////////////////////////////////////////////////////

//IMEMORY.V
imemory imem (
.clock(clock),
.address(pc),
.data_in(0), //no writing during IF stage
.read_write(0), //read operation
.data_out(instr)
);

////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - - - - Main - - - - - - - - - - - - - - - - //
////////////////////////////////////////////////////////////////////////////

//PC logic
always @(posedge clock) begin
  if(reset) begin
    pc <= 32'h01000000;
  end else begin
      pc <= pc + 4;
  end
end

endmodule