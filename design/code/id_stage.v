module id_stage(
  input reset,
  input [31:0] instr, //instruction from IF stage
  output reg [6:0] opcode, //opcode
  output reg [4:0] rs1, //source register 1
  output reg [4:0] rs2, //source register 2
  output reg [4:0] rd, //destination register
  output reg [2:0] funct3, //Funct3 field
  output reg [6:0] funct7, //Funct7 field
  output reg [31:0] imm, //immediate value
  output reg [4:0] shamt //Shift amount
);

////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - - - - Main - - - - - - - - - - - - - - - - //
////////////////////////////////////////////////////////////////////////////

always @(*) begin
  opcode = instr[6:0];
  rs1 = 0;
  rs2 = 0;
  rd = 0;
  funct3 = 0;
  funct7 = 0;
  imm = 0;
  shamt = 0;

  case (opcode)

    // ---------------- U-type ----------------
    7'b0110111, 7'b0010111: begin  //LUI, AUIPC
      rd = instr[11:7];
      imm = {instr[31:12], 12'b0};
    end

    // ---------------- J-type ----------------
    7'b1101111: begin  //JAL
      rd = instr[11:7];
      imm = {{11{instr[31]}}, instr[31], instr[19:12], instr[20], instr[30:21], 1'b0};
    end

    // ---------------- I-type ----------------
    7'b1100111: begin  //JALR
      rs1 = instr[19:15];
      rd = instr[11:7];
      funct3 = instr[14:12];
      imm = {{20{instr[31]}}, instr[31:20]};
    end
    
    7'b0000011: begin  //Loads
      rs1 = instr[19:15];
      rd = instr[11:7];
      funct3 = instr[14:12];
      imm = {{20{instr[31]}}, instr[31:20]};
    end

    7'b0010011: begin  //ALU-immediates
      rs1 = instr[19:15];
      rd = instr[11:7];
      funct3 = instr[14:12];

      case (funct3)

        3'b000, 3'b010, 3'b011, 3'b100, 3'b110, 3'b111: begin //ADDI, SLTI, SLTIU, XORI, ORI, ANDI
          imm = {{20{instr[31]}}, instr[31:20]};
        end

        3'b001, 3'b101: begin //SLLI, SRLI, SRAI
          funct7 = instr[31:25];
          shamt = instr[24:20];
        end

        default: begin 
        end
      endcase
    end

    // ---------------- S-type ----------------
    7'b0100011: begin  //Stores
      rs1 = instr[19:15];
      rs2 = instr[24:20];
      funct3 = instr[14:12];
      imm = {{20{instr[31]}}, instr[31:25], instr[11:7]};
    end

    // ---------------- B-type ----------------
    7'b1100011: begin  //Branches
      rs1 = instr[19:15];
      rs2 = instr[24:20];
      funct3 = instr[14:12];
      imm = {{20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};
    end

    // ---------------- R-type ----------------
    7'b0110011: begin  //ALU-register
      rs1 = instr[19:15];
      rs2 = instr[24:20];
      rd = instr[11:7];
      funct3 = instr[14:12];
      funct7 = instr[31:25];
    end

    // ---------------- Default ----------------
    default: begin 
    end
  endcase
end
endmodule