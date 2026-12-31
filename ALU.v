module alu (
    input      [7:0]  A, B,
    input      [3:0]  ALU_Sel,
    output reg [15:0] ALU_Result);
  
    always @(*) begin
        case (ALU_Sel)
            4'b0000: ALU_Result = A + B;                  // Add
            4'b0001: ALU_Result = A - B;                  // Subtract
            4'b0010: ALU_Result = A * B;                  // Multiply
            4'b0011: ALU_Result = (B != 0) ? (A / B) : 16'd0; // Divide (guarded)
            4'b0100: ALU_Result = A << 1;                 // Left shift
            4'b0101: ALU_Result = A >> 1;                 // Right shift
            4'b0110: ALU_Result = {8'd0, A[6:0], A[7]};   // Rotate left (8-bit)
            4'b0111: ALU_Result = {8'd0, A[0], A[7:1]};   // Rotate right (8-bit)
            4'b1000: ALU_Result = A & B;                  // AND
            4'b1001: ALU_Result = A | B;                  // OR
            4'b1010: ALU_Result = A ^ B;                  // XOR
            4'b1011: ALU_Result = ~(A | B);               // NOR
            4'b1100: ALU_Result = ~(A & B);               // NAND
            4'b1101: ALU_Result = ~(A ^ B);               // XNOR
            4'b1110: ALU_Result = (A > B)  ? 16'd1 : 16'd0; // Greater comparison
            4'b1111: ALU_Result = (A == B) ? 16'd1 : 16'd0; // Equal comparison
            default: ALU_Result = 16'hXXXX;
        endcase
    end
endmodule

module alu_tb;
    reg  [7:0]  A, B;
    reg  [3:0]  ALU_Sel; 
    wire [15:0] ALU_Result;

    alu a1 (
        .A(A), 
        .B(B), 
        .ALU_Sel(ALU_Sel), 
        .ALU_Result(ALU_Result)
    );

    initial begin
        ALU_Sel = 4'b0000; // Operation selection
        A = 8'b11111111; B = 8'b00000000; // A = 255, B = 0 
        #50 A = 8'b1111_0000; B = 8'b0000_1111; // A = 240, B = 15
        #50 A = 8'b1111_1111; B = 8'b1111_1111; // A = 255, B = 255
        #50 $finish;
    end

    initial 
        $monitor($time, " A=%d, B=%d, ALU_Opcode=%d, ALU_Result=%d", A, B, ALU_Sel, ALU_Result);
endmodule
