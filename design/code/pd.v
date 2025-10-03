module pd(
  input clock,
  input reset
);


/////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - - - Signals - - - - - - - - - - - - - - - - //
/////////////////////////////////////////////////////////////////////////////

//IF_STAGE
wire [31:0] pc;
wire [31:0] instr;

//ID_STAGE
wire [6:0] opcode;
wire [4:0] rd, rs1, rs2;
wire [2:0] funct3;
wire [6:0] funct7;
wire [31:0] imm;
wire [4:0] shamt;

//REGISTER_FILE
wire [31:0] data_rs1, data_rs2;

//EX_STAGE
wire [31:0] alu_result;
wire branch_taken;

////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - Instantiations - - - - - - - - - - - - - - //
////////////////////////////////////////////////////////////////////////////

//IF_STAGE
if_stage if_stage_inst(
  .clock(clock),
  .reset(reset),
  .pc(pc),
  .instr(instr)
);

//ID_STAGE
id_stage id_stage_inst(
  .reset(reset),
  .instr(instr),
  .opcode(opcode),
  .rd(rd),
  .rs1(rs1),
  .rs2(rs2),
  .funct3(funct3),
  .funct7(funct7),
  .imm(imm),
  .shamt(shamt)
);

//REGISTER_FILE.V
register_file rf_inst(
  .clock(clock),
  .addr_rs1(rs1),
  .addr_rs2(rs2),
  .addr_rd(rd), //dont need writes (only in PD4)
  .data_rd(0),
  .write_enable(0), //disable writes for PD3
  .data_rs1(data_rs1),
  .data_rs2(data_rs2)
);

//EX_STAGE
ex_stage ex_stage_inst(
  .pc(pc),
  .rs1_data(data_rs1),
  .rs2_data(data_rs2),
  .imm(imm),
  .opcode(opcode),
  .funct3(funct3),
  .funct7(funct7),
  .shamt(shamt),
  .alu_result(alu_result),
  .branch_taken(branch_taken)
);

endmodule