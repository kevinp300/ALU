interface alu_if #(parameter int WIDTH = 8);
    import alu_pkg::*;

    //DUT imports
    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    alu_op_e op;

    //DUT outputs 
    logic [WIDTH-1:0] y;
    logic carry_out;
    logic zero;

    //View from DUT side: reads a,b,op and drives y, carry_out, zero
    modport dut_mp(
        input a, b, op,
        output y, carry_out, zero
    );

    //View from TB side: drives a,b,op and reads y, carry_out, zero
    modport tb_mp (
        output a, b, op,
        input y, carry_out, zero
    );

endinterface : alu_if