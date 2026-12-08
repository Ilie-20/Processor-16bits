

module APB_MEM_SLAVE_V2
    #(parameter  width = 16,
      parameter  depth = 16
    )
(
        input   logic                   pclk_m,
        input   logic                   preset_m,
        input   logic   [depth-1:0]     paddr_m,
        input   logic                   psel_m,
        input   logic                   penable_m,
        input   logic                   pwrite_m,
        input   logic   [width-1:0]     pwdata_m,
        output  logic   [width-1:0]     prdata_m,
        output  logic                   pready_m
    );
    
    localparam width_m = 16;
    localparam depth_m = 10;
    logic [depth_m-1:0] APB_mwaddr_X_datamem;  
    logic [depth_m-1:0] APB_mraddr_X_datamem;   
    logic [width_m-1:0] APB_mwdata_X_datamem;
    logic APB_Wen_X_detamem;
    logic [width_m-1:0] APB_mrdata_X_datamem;
    
APB_SLAVE_MEMORY_INTERFACE 
#(
    .width(width_m),
    .depth(depth_m)
)
    APB_SLAVE_0(
        .pclk(pclk_m),
        .preset(preset_m),
        .paddr(paddr_m),
        .psel(psel_m),
        .penable(penable_m),
        .pwrite(pwrite_m),
        .pwdata(pwdata_m),
        .prdata(prdata_m),
        .pready(pready_m),
       
        .mwaddr(APB_mwaddr_X_datamem),
        .mraddr(APB_mraddr_X_datamem),
        .mwdata(APB_mwdata_X_datamem),
        .mrdata(APB_mrdata_X_datamem),
        .w_en(APB_Wen_X_detamem),
        .mready(1)
    );


data_mem
#(.width(width_m),
  .depth(depth_m)
)
Data_memory_0
(
    .clock(pclk),
    .addr_read(APB_mraddr_X_datamem),
    .addr_write(APB_mwaddr_X_datamem),
    .data_write(APB_mwdata_X_datamem),
    .w_en(APB_Wen_X_detamem),
    .data_read(APB_mrdata_X_datamem)
    );
    
endmodule
