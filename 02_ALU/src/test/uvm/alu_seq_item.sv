// ADS I Class Project
// Assignment 02: Arithmetic Logic Unit and UVM Testbench
//
// Chair of Electronic Design Automation, RPTU University Kaiserslautern-Landau
// File created on 09/21/2025 by Tharindu Samarakoon (gug75kex@rptu.de)
// File updated on 10/31/2025 by Tobias Jauch (tobias.jauch@rptu.de)

/*`include "uvm_macros.svh"
import uvm_pkg::*;
import alu_tb_config_pkg::*;

class alu_seq_item extends uvm_sequence_item;

    //ToDo: define the fields of the sequence item
    rand bit [DATA_WIDTH-1:0] operandA;   // TEMP STUB
    rand bit [DATA_WIDTH-1:0] operandB;   // TEMP STUB
    rand ALUOp                operation;  // TEMP STUB
    bit      [DATA_WIDTH-1:0] aluResult;  // TEMP STUB

    //ToDo: register the class with the factory
    `uvm_object_utils(alu_seq_item)       // TEMP STUB (replace with _begin/_end + uvm_field_* later)

    //ToDo: add constraint for operation field

    virtual function string convert2str();
        return $sformatf("operandA: 0x%0x, operandB: 0x%0x, operation: %0p, aluResult: 0x%0x", operandA, operandB, operation, aluResult);
    endfunction

    function new(string name = "alu_seq_item"); 
        super.new(name);
    endfunction   

endclass
*/

`include "uvm_macros.svh"
import uvm_pkg::*;
import alu_tb_config_pkg::*;

class alu_seq_item extends uvm_sequence_item;

    // Transaction fields
    rand bit [DATA_WIDTH-1:0] operandA;
    rand bit [DATA_WIDTH-1:0] operandB;
    rand ALUOp                operation;

    bit [DATA_WIDTH-1:0] aluResult;

    // Factory registration and field automation
    `uvm_object_utils_begin(alu_seq_item)
        `uvm_field_int(operandA, UVM_ALL_ON)
        `uvm_field_int(operandB, UVM_ALL_ON)
        `uvm_field_enum(ALUOp, operation, UVM_ALL_ON)
        `uvm_field_int(aluResult, UVM_ALL_ON)
    `uvm_object_utils_end

    // Restrict operation to valid ALU operations
    constraint aluOp_constraint {
        operation inside {
            ADD, SUB, AND, OR, XOR,
            SLL, SRL, SRA, SLT, SLTU, PASSB
        };
    }

    // Convert transaction into a readable string
    virtual function string convert2str();
        return $sformatf(
            "operandA: 0x%08h, operandB: 0x%08h, operation: %s, aluResult: 0x%08h",
            operandA, operandB, operation.name(), aluResult
        );
    endfunction

    function new(string name = "alu_seq_item");
        super.new(name);
    endfunction

endclass
