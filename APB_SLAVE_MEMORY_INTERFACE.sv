

module APB_SLAVE_MEMORY_INTERFACE
    #(
        parameter width=16,
        parameter depth=16
    )
(
        //APB Side
        input   logic           pclk,
        input   logic           preset,
        input   logic   [depth-1:0]   paddr,
        input   logic           psel,
        input   logic           penable,
        input   logic           pwrite,
        input   logic   [width-1:0]  pwdata,
        output  logic   [width-1:0]  prdata,
        output  logic           pready,
        
        //Peripheral Side
        output logic    [depth-1:0]   mwaddr,
        output  logic   [depth-1:0]   mraddr,
        output logic    [width-1:0]  mwdata,
        input   logic   [width-1:0]  mrdata,
        output  logic           w_en,
        input   logic           mready
    );
    
    localparam IDLE_state = 0;
    localparam SELECT_state = 1;
    localparam DATA_state = 2;
    logic [1:0] state;
    
    always_ff @(posedge pclk) begin
        if(preset == 1) begin
            state <= IDLE_state;
        end else begin
            case(state)
                IDLE_state: if(psel == 1) state<=SELECT_state;
                SELECT_state: if(mready == 1) state<=DATA_state;
                default: state<=IDLE_state;
            endcase
        
        end   
        
    end
    
    assign pready = mready;
    
    assign prdata = (state == DATA_state && pwrite == 0 && penable == 1)? mrdata:0;
    
    assign mwaddr = (state == SELECT_state && pwrite == 1 && penable == 1)? paddr:0;
    
    assign mwdata = (state == SELECT_state && pwrite == 1 && penable == 1)? pwdata:0;
    
    assign w_en = (state == SELECT_state && pwrite == 1 )? pwrite:0;
    
    assign mraddr = (state == SELECT_state && pwrite == 0 && penable == 1)? paddr:0;
    
endmodule
