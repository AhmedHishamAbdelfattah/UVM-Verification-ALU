`ifndef ALU_AGENT_SVH
`define ALU_AGENT_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;
`include "alu_driver.sv"
`include "alu_sequencer.sv"
`include "alu_monitor.sv"

class alu_agent extends uvm_agent;

  alu_driver    drv;
  alu_sequencer sqr;
  alu_monitor   mon;

  uvm_active_passive_enum is_active = UVM_ACTIVE;

  `uvm_component_utils(alu_agent)

  function new(string name = "alu_agent" , uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info(get_type_name(), "alu agent build phase", UVM_LOW)

    if(!uvm_config_db #(uvm_active_passive_enum)::get(null, "uvm_test_top.env.agt", "is_active", is_active ))
      `uvm_fatal(get_type_name(), "Failed to get agent enum value...")

    `uvm_info(get_type_name(), $sformatf("AGENT TYPE IS %p", is_active), UVM_LOW)

    mon = alu_monitor::type_id::create("mon",this);      //TODO::TRY REMOVING IT FROM AGENT AND CHECK THE GETTING ACCESS FOR INTERFACE

    if(is_active == UVM_ACTIVE) begin
      drv = alu_driver::type_id::create("drv", this);
      sqr = alu_sequencer::type_id::create("sqr", this);
    end

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(is_active == UVM_ACTIVE) begin
      drv.seq_item_port.connect(sqr.seq_item_export);
    end
  endfunction

endclass

`endif