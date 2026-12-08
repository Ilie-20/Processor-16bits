
module REGISTER_FILE(
    input   logic           clock,
    input   logic   [3:0]   addr_operand0,
    input   logic   [3:0]   addr_operand1,
    input   logic           w_en,
    input   logic   [3:0]   addr_result,
    input   logic   [15:0]  data_write,
    output  logic   [15:0]  operand0,
    output  logic   [15:0]  operand1
    );
    
    logic [15:0] mem [0:15];
    
    always_ff @(posedge clock) begin
        if(w_en) begin
            mem[addr_result] <= data_write;
        end
    end
    
    assign operand0 = mem[addr_operand0];
    assign operand1 = mem[addr_operand1];
    
endmodule
