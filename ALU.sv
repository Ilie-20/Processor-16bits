module ALU(
    input   logic   [3:0]   opcode,
    input   logic   [15:0]  operand0,
    input   logic   [15:0]  operand1,
    output  logic   [15:0]  result,
    output  logic           zero
    );
    always_comb begin
        
        case(opcode)
            4'b0000: result = 0;    
            1:  result = operand0+operand1;
            2:  result = operand0-operand1;
            3:  result = operand0*operand1;
            4:  result = operand1>>1;
            
            6:  result = operand0 & operand1;
            7:  result = operand0 | operand1;
            8:  result = operand0 ^ operand1;
            
            10: result = operand1;
            11: result = operand1;
            12: result = operand1;
            13: result = operand0;
            14: result = operand1;
            15: result = operand1;
            
            default: result = 0;
        endcase
    end
    
    assign  zero = (result == 0) ? 1 : 0;
endmodule
