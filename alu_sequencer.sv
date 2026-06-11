`ifndef ALU_SEQUENCER_SVH
`define ALU_SEQUENCER_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_transaction.sv"

class alu_sequencer extends uvm_sequencer #(alu_transaction);

  `uvm_component_utils(alu_sequencer)

  function new(string name = "alu_sequencer" , uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info(get_type_name(), "alu sequencer build phase", UVM_LOW)
  endfunction

endclass

`endif