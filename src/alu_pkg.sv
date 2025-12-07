//Package is where you keep:
//typedefs
//enums 
//parameters 
//helper functions 

package alu_pkg;
    typedef enum logic [2:0]{
        ALU_ADD = 3'b000,
        ALU_SUB = 3'b001,
        ALU_AND = 3'b010,
        ALU_OR  = 3'b011,
        ALU_XOR = 3'b100,
        ALU_SHL = 3'b101, //shift left by 1
        ALU_SHR = 3'b110  //shift right by 1
    }alu_op_e;
endpackage : alu_pkg