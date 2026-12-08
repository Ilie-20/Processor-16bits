module RALU(
    input   logic           clock,
    input   logic   [3:0]   opcode,
    input   logic   [3:0]   addr_operand0,
    input   logic   [3:0]   addr_operand1,
    input   logic   [15:0]  instr_value,
    input   logic   [3:0]   addr_result,
    input   logic   [15:0]  data_mem_data_read,
    input   logic           w_en,
    output  logic   [15:0]  operand0,
    output  logic   [15:0]  operand1,
    output  logic   [15:0]  result,
    output  logic           zero_flag
    );
    
    logic [15:0] REG_X_OP1;
    logic        ALU_X_ZERO;
    logic [15:0] MUX_X_OUT;
    
    ALU ALU0(
    .opcode(opcode),
    .operand0(operand0),
    .operand1(MUX_X_OUT),
    .result(result),
    .zero(ALU_X_ZERO)
    );
    
    REG_ZERO_FLAG REG_ZERO_FLAG0(
    .clock(clock),
    .in(ALU_X_ZERO),
    .out(zero_flag)
    );
    
    REGISTER_FILE REGISTER_FILE0(
    .clock(clock),
    .addr_operand0(addr_operand0),
    .addr_operand1(addr_operand1),
    .w_en(w_en),
    .addr_result(addr_result),
    .data_write(result),
    .operand0(operand0),
    .operand1(REG_X_OP1)
    );
    
    MUX MUX0(
    .opcode(opcode),
    .i0(0),
    .i1(REG_X_OP1),
    .i2(REG_X_OP1),
    .i3(REG_X_OP1),
    .i4(REG_X_OP1),
    .i5(0),
    .i6(REG_X_OP1),
    .i7(REG_X_OP1),
    .i8(REG_X_OP1),
    .i9(0),
    .i10(instr_value),
    .i11(instr_value),
    .i12(instr_value),
    .i13(REG_X_OP1),
    .i14(data_mem_data_read),
    .i15(0),
    .out(MUX_X_OUT)
    );
    
    
endmodule
