module PROCESSOR(
        input   logic   [31:0]  instr_mem_data_read,
        //input   logic   [15:0]  data_mem_data_read,
        input   logic           clock,
        input   logic           reset,
        //output  logic   [15:0]  data_mem_addr_read,
        //output  logic   [15:0]  data_mem_addr_write,
        //output  logic   [15:0]  data_mem_data_write,
        output  logic   [7:0]   instr_mem_addr_read,
        //output  logic           data_mem_w_en,  
        
        //APB side
        output  logic   [9:0]   paddr,
        output logic            psel_mem,
        output   logic          penable,
        output  logic           pwrite,
        output  logic   [15:0]  pwdata,
        input   logic   [15:0]  prdata,
        input   logic           pready
    
    );
    
    logic CB_X_W_EN;
    logic RALU_X_ZERO_FLAG;
    logic CB_X_PC_EN;
    logic CB_X_DO_JUMP;
    logic   [15:0]  data_mem_addr_read; 
    logic   [15:0]  data_mem_addr_write;
    logic   [15:0]  data_mem_data_write;
    logic   [15:0]  data_mem_data_read;
    logic           wr_transfer;        
    logic           rd_transfer;        
    logic           block_pc;           
    
    RALU RALU0(
    .clock(clock),
    .opcode(instr_mem_data_read[31:28]),
    .addr_operand0(instr_mem_data_read[23:20]),
    .addr_operand1(instr_mem_data_read[19:16]),
    .instr_value(instr_mem_data_read[15:0]),
    .addr_result(instr_mem_data_read[27:24]),
    .data_mem_data_read(data_mem_data_read),
    .w_en(CB_X_W_EN),
    .operand0(data_mem_addr_read),
    .operand1(data_mem_addr_write),
    .result(data_mem_data_write),
    .zero_flag(RALU_X_ZERO_FLAG)
    );
    
    CONTROL_BLOCK CONTROL_BLOCK0(
    .opcode(instr_mem_data_read[31:28]),
    .zero_flag(RALU_X_ZERO_FLAG),
    .ralu_w_en(CB_X_W_EN),
    .pc_en(CB_X_PC_EN),
    .do_jump(CB_X_DO_JUMP),
    .data_mem_w_en(data_mem_w_en),
    .wr_transfer(wr_transfer),
    .rd_transfer(rd_transfer)
    
);

    PC PC0(
    .clock(clock),
    .reset(reset),
    .en(CB_X_PC_EN & !block_pc),
    .do_jump(CB_X_DO_JUMP),
    .jump_value(data_mem_data_write[7:0]),
    .pc(instr_mem_addr_read)
    );
    
    APB_MASTER APB_MASTER0(
    
    .clock(clock),
    .reset(reset),
    .data_mem_addr_read(data_mem_addr_read),
    .data_mem_addr_write(data_mem_addr_write),
    .data_mem_data_write(data_mem_data_write),
    .data_mem_data_read(data_mem_data_read),
    .wr_transfer(wr_transfer),
    .rd_transfer(rd_transfer),
    .block_pc(block_pc),
    
    
    .paddr(paddr),
    .psel_mem(psel_mem),
    .penable(penable),
    .pwrite(pwrite),
    .pwdata(pwdata),
    .prdata(prdata),
    .pready(pready)
    );
    
endmodule
