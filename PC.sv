

module PC(
    input   logic           clock,
    input   logic           reset,
    input   logic           en,
    input   logic           do_jump,
    input   logic   [7:0]   jump_value,
    output  logic   [7:0]   pc
    );
    
    logic [7:0] counter;
    always_ff @(posedge clock) begin
        if(reset == 1) begin
            counter <= 0;
        end
        if(reset ==0) begin
            if(en == 1) begin
                if(do_jump == 0) begin
                    counter <= counter+1;
                    pc <= counter;
                end
                if(do_jump ==1) begin
                    pc <= jump_value;
                end
            end
            if(en == 0) begin
                pc<=pc;
            end
        end
    end
    
endmodule
