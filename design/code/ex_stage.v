module ex_stage(
    input [31:0] pc,
    input [31:0] rs1_data,
    input [31:0] rs2_data,
    input [31:0] imm,
    input [6:0] opcode,
    input [2:0] funct3,
    input [6:0] funct7,
    input [4:0] shamt,
    output reg [31:0] alu_result,
    output reg branch_taken
);

////////////////////////////////////////////////////////////////////////////
// - - - - - - - - - - - - - - - - - Main - - - - - - - - - - - - - - - - //
////////////////////////////////////////////////////////////////////////////

always @(*) begin
    alu_result = 0;
    branch_taken = 0;

    case(opcode)
        // ---------------- LUI ----------------
        7'b0110111: alu_result = imm;  //LUI - load upper immediate

        // ---------------- AUIPC ----------------
        7'b0010111: alu_result = pc + imm;  //AUIPC - add upper immediate to PC 

        // ---------------- JUMPS ----------------
        7'b1101111: begin
            alu_result = pc + imm; //JAL
            branch_taken = 0; //forcing 0 for pd3
        end

        7'b1100111: begin
            alu_result = (rs1_data + imm) & ~32'h1; //JALR
            branch_taken = 0;  //forcing 0 for pd3
        end

        // ---------------- Branches ----------------
        7'b1100011: begin
            alu_result = pc + imm;
            //UNCOMMENT FOR PD4
            // case(funct3) 
            //     3'b000: branch_taken = (rs1_data == rs2_data); //BEQ - branch if equal
            //     3'b001: branch_taken = (rs1_data != rs2_data); //BNQ - branch not equal
            //     3'b100: branch_taken = ($signed(rs1_data) < $signed(rs2_data)); //BLT - branch if less than
            //     3'b101: branch_taken = ($signed(rs1_data) >= $signed(rs2_data)); //BGE - branch greater or equal
            //     3'b110: branch_taken = (rs1_data < rs2_data); //BLTU - unsigned BLT
            //     3'b111: branch_taken = (rs1_data >= rs2_data); //BGEU - unsigned BGE
            //     default: begin end
            // endcase
        end

        // ---------------- Loads ----------------
        7'b0000011: alu_result = rs1_data + imm;

        // ---------------- Stores ----------------
        7'b0100011: alu_result = rs1_data + imm;
        
        // ---------------- I type ALU-immediates ----------------
        7'b0010011: begin
            case (funct3)
                3'b000: alu_result = rs1_data + imm; //ADDI
                3'b010: alu_result = ($signed(rs1_data) < $signed(imm)) ? 1 : 0; //SLTI
                3'b011: alu_result = (rs1_data < imm) ? 1 : 0; //SLTIU
                3'b100: alu_result = rs1_data ^ imm; //XORI
                3'b110: alu_result = rs1_data | imm; //ORI
                3'b111: alu_result = rs1_data & imm; //ANDI
                3'b001: alu_result = rs1_data << shamt; //SLLI
                3'b101: begin
                    if(funct7[5] == 0) begin
                        alu_result = (rs1_data >> shamt); //SRLI
                    end else begin
                        alu_result = ($signed(rs1_data) >>> shamt); //SRAI
                    end
                end
            endcase
        end

        // ---------------- R-type ----------------
         7'b0110011: begin
            case (funct3)
                3'b000: begin
                    if(funct7[5] == 0) begin
                        alu_result = (rs1_data + rs2_data); //ADD
                    end else begin
                        alu_result = (rs1_data - rs2_data); //SUB
                    end
                end
                3'b001: alu_result = rs1_data << rs2_data[4:0]; //SLL
                3'b010: alu_result = ($signed(rs1_data) < $signed(rs2_data)) ? 1 : 0; //SLT
                3'b011: alu_result = (rs1_data < rs2_data) ? 1 : 0; //SLTU
                3'b100: alu_result = rs1_data ^ rs2_data; //XOR
                3'b101: begin
                    if(funct7[5] == 0) begin
                        alu_result = (rs1_data >> rs2_data[4:0]); //SRL
                    end else begin
                        alu_result = ($signed(rs1_data) >>> rs2_data[4:0]); //SRA
                    end
                end
                3'b110: alu_result = rs1_data | rs2_data; //OR
                3'b111: alu_result = rs1_data & rs2_data; //AND
            endcase
        end
        default: begin end
    endcase
end
endmodule