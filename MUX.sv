
module MUX(
    input   logic   [3:0]   opcode,
    input   logic   [15:0]  i0,
    input   logic   [15:0]  i1,
    input   logic   [15:0]  i2,
    input   logic   [15:0]  i3,
    input   logic   [15:0]  i4,
    input   logic   [15:0]  i5,
    input   logic   [15:0]  i6,
    input   logic   [15:0]  i7,
    input   logic   [15:0]  i8,
    input   logic   [15:0]  i9,
    input   logic   [15:0]  i10,
    input   logic   [15:0]  i11,
    input   logic   [15:0]  i12,
    input   logic   [15:0]  i13,
    input   logic   [15:0]  i14,
    input   logic   [15:0]  i15,
    
    output  logic   [15:0]  out
    );
    
    always_comb begin
        case(opcode)
            0: out = i0;
            1: out = i1;
            2: out = i2;
            3: out = i3;
            4: out = i4;
            5: out = i5;
            6: out = i6;
            7: out = i7;
            8: out = i8;
            9: out = i9;
            10: out = i10;
            11: out = i11;
            12: out = i12;
            13: out = i13;
            14: out = i14;
            15: out = i15;
            default out = i0;
        endcase
        
    end
    
endmodule
