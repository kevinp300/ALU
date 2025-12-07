// Simple parameterized ALU in Verilog
import alu_pkg::*;

module simple_alu
#(
    parameter WIDTH = 8
)
(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  alu_op_e       op,        // 0:add 1:sub 2:and 3:or 4:xor 5:shift_left 6:shift_right

    output logic  [WIDTH-1:0] y,
    output logic              carry_out,
    output logic              zero
);

    logic [WIDTH:0] tmp;  // one extra bit for carry/borrow

    always_comb begin
        // default
        tmp = '0;

        case (op)
            ALU_ADD: tmp = a + b;
            ALU_SUB: tmp = a - b;
            ALU_AND: tmp = a & b;
            ALU_OR:  tmp = a | b;
            ALU_XOR: tmp = a ^ b;
            ALU_SHL: tmp = a << 1;
            ALU_SHR: tmp = a >> 1;
            default: tmp = '0;
        endcase

        y         = tmp[WIDTH-1:0];
        carry_out = tmp[WIDTH];
        zero      = (y == '0);
    end

endmodule

//op → make it a typedef enum logic [2:0] in a package (SV style)

