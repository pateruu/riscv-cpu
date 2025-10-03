
/* Your Code Below! Enable the following define's 
 * and replace ??? with actual wires */
// ----- signals -----
// You will also need to define PC properly
`define F_PC                pc
`define F_INSN              instr

`define D_PC                pc
`define D_OPCODE            opcode
`define D_RD                rd
`define D_RS1               rs1
`define D_RS2               rs2
`define D_FUNCT3            funct3
`define D_FUNCT7            funct7
`define D_IMM               imm
`define D_SHAMT             shamt

`define R_WRITE_ENABLE      0
`define R_WRITE_DESTINATION rd
`define R_WRITE_DATA        0
`define R_READ_RS1          rs1
`define R_READ_RS2          rs2
`define R_READ_RS1_DATA     data_rs1
`define R_READ_RS2_DATA     data_rs2

`define E_PC                pc
`define E_ALU_RES           alu_result
`define E_BR_TAKEN          branch_taken

// ----- signals -----

// ----- design -----
`define TOP_MODULE                 pd
// ----- design -----
