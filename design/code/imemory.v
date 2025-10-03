module imemory #()
(
    input clock, 
    input [31:0] address,
    input [31:0] data_in, 
    input read_write, 
    output reg [31:0] data_out
);

reg [7:0] imem [`MEM_DEPTH - 1: 0]; //Memory array
wire [31:0] index = address - 32'h01000000; //align memory array index to address index
reg [31:0] tmp [`LINE_COUNT - 1:0];        // Temporary word array for $readmemh

//Load benchmark into memory
integer i;
initial begin
    $readmemh(`MEM_PATH, tmp);  // Load 32-bit words into tmp
    for (i = 0; i < `LINE_COUNT; i = i + 1) begin
        // Unpack into byte-addressable imem (little-endian)
        imem[i*4+0] = tmp[i][7:0];
        imem[i*4+1] = tmp[i][15:8];
        imem[i*4+2] = tmp[i][23:16];
        imem[i*4+3] = tmp[i][31:24];
    end
end

//Sequential Writes
always @(posedge clock) begin
    
    if(read_write == 1) begin
        //Write each byte from data_in to address given in little endian format
        imem[index] <= data_in[7:0];
        imem[index+1] <= data_in[15:8];
        imem[index+2] <= data_in[23:16];
        imem[index+3] <= data_in[31:24];
    end
end

//Combinational Reads
always @(*) begin

    data_out = 0; //default value
    if(read_write == 0) begin
        //Use concatenation to read data from imem and put into data_out reg
        data_out = {imem[index+3], imem[index+2], imem[index+1], imem[index]};
    end
end

endmodule
