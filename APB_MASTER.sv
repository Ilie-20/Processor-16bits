
module APB_MASTER(
    //Processor side
    input   logic           clock,
    input   logic           reset,
    input   logic   [15:0]  data_mem_addr_read,
    input   logic   [15:0]  data_mem_addr_write,
    input   logic   [15:0]  data_mem_data_write,
    output  logic   [15:0]  data_mem_data_read,
    input   logic           wr_transfer,
    input   logic           rd_transfer,
    output  logic           block_pc,
    
    //APB side
    output  logic   [9:0]   paddr,
    output logic            psel_mem,
    output   logic          penable,
    output  logic           pwrite,
    output  logic   [15:0]  pwdata,
    input   logic   [15:0]  prdata,
    input   logic           pready
    );
    
    
    localparam IDLE_state = 2'b00;
    localparam SETUP_state = 2'b01;
    localparam ACCESS_state = 2'b11;
    
    logic [1:0] state;
    
    always_ff @(posedge clock) begin
        if(reset == 1) begin
            state <= IDLE_state;
        end else begin
           case(state)
            IDLE_state: if(wr_transfer == 1 || rd_transfer == 1) begin
                            state <= SETUP_state;
                        end else state <= IDLE_state;
           
           SETUP_state: state <= ACCESS_state;
           
           ACCESS_state: if(pready == 1) begin
                            if(wr_transfer == 1 || rd_transfer == 1) begin
                                state <= SETUP_state;
                            end else state <= IDLE_state;
                         end else state<=ACCESS_state;
           
           default: state <= IDLE_state;
           endcase 
            
        end
        end
        assign data_mem_data_read = (state == ACCESS_state && pready == 1) ? prdata:0;
        assign block_pc = (
                            (
                                state == IDLE_state &&
                                (wr_transfer == 1 || rd_transfer == 1)
                            ) ||
                            (
                                (state == SETUP_state)
                            ) ||
                            (
                                (state == ACCESS_state) &&
                                (pready == 1)
                             )
                            ) ? 1:0;
        assign paddr = (
                        (state == SETUP_state) ||
                        (state == ACCESS_state)
                        ) ? 
                            (wr_transfer == 1) ? 
                                                data_mem_addr_write:
                                                data_mem_addr_read
                                                :
                            0;
        assign psel_mem = (
                            (state == SETUP_state || state == ACCESS_state) &&
                            (
                                ((wr_transfer == 1) && (data_mem_addr_write[15:10] == 0)) ||
                                ((rd_transfer == 1) && (data_mem_addr_read[15:0] == 0))
                             )
                           )?  1 : 0;
       assign penable = (state==ACCESS_state)? 1:0;
       assign pwrite = (
                            (state == SETUP_state || state == ACCESS_state) &&
                            (wr_transfer == 1)
                        )
                        ? 1:0;
       assign pwdata = data_mem_data_write;
    
    
    
endmodule
