`timescale 1ps/1ps 

import alu_pkg::*;  // brings in alu_op_e , ALU_ADD, etc.

module alu_tb;

    localparam int WIDTH = 8;

    // Interface instance 
    alu_if #(WIDTH) alu_bus();

    // DUT instance
    simple_alu #(.WIDTH(WIDTH)) dut (
        .a         (alu_bus.a),
        .b         (alu_bus.b),
        .op        (alu_bus.op),
        .y         (alu_bus.y),
        .carry_out (alu_bus.carry_out),
        .zero      (alu_bus.zero)
    );

    // Task: apply one ALU operation and check result
    task automatic do_op(
        input  logic   [WIDTH-1:0] a_i,
        input  logic   [WIDTH-1:0] b_i,
        input  alu_op_e            op_i,
        input  string              name
    );

        logic [WIDTH:0]   expected_tmp;
        logic [WIDTH-1:0] expected_y;
        logic             expected_zero;
        logic             expected_carry;

        // Drive via interface
        alu_bus.a  = a_i;
        alu_bus.b  = b_i;
        alu_bus.op = op_i;

        #1;

        expected_tmp = '0;

        case (op_i)
            ALU_ADD: expected_tmp = a_i + b_i;
            ALU_SUB: expected_tmp = a_i - b_i;
            ALU_AND: expected_tmp = a_i & b_i;
            ALU_OR : expected_tmp = a_i | b_i;
            ALU_XOR: expected_tmp = a_i ^ b_i;
            ALU_SHL: expected_tmp = a_i << 1;
            ALU_SHR: expected_tmp = a_i >> 1;
            default: expected_tmp = '0;
        endcase

        expected_y     = expected_tmp[WIDTH-1:0];
        expected_carry = expected_tmp[WIDTH];
        expected_zero  = (expected_y == '0);

        // CHECK
        if (alu_bus.y         !== expected_y   || 
            alu_bus.carry_out !== expected_carry || 
            alu_bus.zero      !== expected_zero) begin
        
            $error("[%s] MISMATCH: a=%0d b=%0d op=%s | y=%0d (exp %0d) carry=%0b (exp %0b) zero=%0b (exp %0b)",
                   name, a_i, b_i, op_i.name(),
                   alu_bus.y, expected_y,
                   alu_bus.carry_out, expected_carry,
                   alu_bus.zero, expected_zero);
        end
        else begin
            $display("[%s] PASS: a=%0d b=%0d op=%s | y=%0d carry=%0b zero=%0b",
                     name, a_i, b_i, op_i.name(),
                     alu_bus.y, alu_bus.carry_out, alu_bus.zero);
        end
    endtask
    
    // Main Stimulus
    initial begin
        alu_bus.a  = '0;
        alu_bus.b  = '0;
        alu_bus.op = ALU_ADD;

        #5;

        do_op(8'd3,  8'd5,  ALU_ADD, "ADD 3+5");
        do_op(8'd10, 8'd4,  ALU_SUB, "SUB 10-4");
        do_op(8'd6,  8'd9,  ALU_AND, "AND 6&9");
        do_op(8'd6,  8'd9,  ALU_OR,  "OR 6|9");
        do_op(8'd6,  8'd9,  ALU_XOR, "XOR 6^9");
        do_op(8'd4,  8'd0,  ALU_SHL, "SHL 4<<1");
        do_op(8'd4,  8'd0,  ALU_SHR, "SHR 4>>1");
        do_op(8'd5,  8'd5,  ALU_SUB, "SUB 5-5 (zero)");

        $display("ALU testbench completed.");
        $finish;
    end

endmodule
