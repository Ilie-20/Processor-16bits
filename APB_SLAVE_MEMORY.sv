
module APB_SLAVE_MEMORY(
        input   logic           pclk,
        input   logic           preset,
        input   logic   [9:0]   paddr,
        input   logic           psel,
        input   logic           penable,
        input   logic           pwrite,
        input   logic    [15:0] pwdata,
        output  logic   [15:0]  prdata,
        output  logic           pready
    );
    
    logic [15:0]mem[0:1023];
    assign pready = 1;
    
    always_ff @(posedge pclk) begin
        
        if(psel == 1 && penable == 1 && pwrite == 0) begin
            prdata <= mem[paddr];
        end
        
        if(psel == 1 && penable == 1 && pwrite == 1) begin
            mem[paddr] = pwdata;
        end
    
    end
    
endmodule
