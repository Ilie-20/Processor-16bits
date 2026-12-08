
module data_mem
#(parameter width=16,
  parameter depth=16
)
(
    input   logic                clock,
    input   logic [depth-1:0]    addr_read,
    input   logic [depth-1:0]    addr_write,
    input   logic [width-1:0]    data_write,
    input   logic                w_en,
    output  logic [width-1:0]    data_read
    );
    
    logic [depth:0] mem[0:width**2-1];
    
    always_ff @(posedge clock) begin
        if(w_en == 1) begin
            mem[addr_write]<=data_write;
        end
    end
    assign data_read = mem[addr_read];

    initial begin
        
    end
    
endmodule
