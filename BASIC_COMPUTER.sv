
module BASIC_COMPUTER(
    input   logic   clock,
    input   logic   reset
);

logic [31:0] instrMem_X_data;
logic [7:0] PROCESSOR_x_Instr;
//logic [15:0] dataMem_x_dataRead;
//logic [15:0] PROCESSOR_X_dataMemREAD;
//logic [15:0] PROCESSOR_X_datameWRITE;
//logic [15:0] PROCESSOR_X_dataMemData;
//logic PROCESSOR_EN;
logic [9:0] master_X_slave_paddr;
logic       master_X_slave_psel;
logic       master_X_slave_en;
logic       master_X_slave_wr;
logic [15:0] master_X_slave_pwdata;
logic [15:0] slave_X_master_prdata;
logic       slave_X_master_pready;


/*data_mem data_mem0(
    .clock(clock),
    .addr_read(PROCESSOR_X_dataMemREAD),
    .addr_write(PROCESSOR_X_datameWRITE),
    .data_write(PROCESSOR_X_dataMemData),
    .w_en(PROCESSOR_EN),
    .data_read(dataMem_x_dataRead)
    );
*/
instr_mem instr_mem0(
        .addr_read(PROCESSOR_x_Instr),
        .data_read(instrMem_X_data)
    );
    
    
 PROCESSOR PROCESSOR0(
        .instr_mem_data_read(instrMem_X_data),
        //.data_mem_data_read(dataMem_x_dataRead),
        .clock(clock),
        .reset(reset),
        //.data_mem_addr_read(PROCESSOR_X_dataMemREAD),
        //.data_mem_addr_write(PROCESSOR_X_datameWRITE),
        //.data_mem_data_write(PROCESSOR_X_dataMemData),
        .instr_mem_addr_read(PROCESSOR_x_Instr),
        //.data_mem_w_en(PROCESSOR_EN), 
        
        .paddr(master_X_slave_paddr),
        .psel_mem(master_X_slave_psel),
        .penable(master_X_slave_en),
        .pwrite(master_X_slave_wr),
        .pwdata(master_X_slave_pwdata),
        .prdata(slave_X_master_prdata),
        .pready(slave_X_master_pready)
    );
    
     APB_SLAVE_MEMORY APB_SLAVE_MEM_V1(
        .pclk(clock),
        .preset(reset),
        .paddr(master_X_slave_paddr),
        .psel(master_X_slave_psel),
        .penable(master_X_slave_en),
        .pwrite(master_X_slave_wr),
        .pwdata(master_X_slave_pwdata),
        .prdata(slave_X_master_prdata),
        .pready(slave_X_master_pready)
    );
    
endmodule
