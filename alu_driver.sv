`ifndef ALU_DRIVER_SVH
`define ALU_DRIVER_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_transaction.sv"
`include "common_cfg.sv"

class alu_driver extends uvm_driver #(alu_transaction);

  common_cfg m_cfg;

  virtual alu_if alu_vif;

  `uvm_component_utils(alu_driver)

  function new(string name = "alu_driver" , uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info(get_type_name(), "alu driver build phase", UVM_LOW)

    if(!uvm_config_db #(virtual alu_if)::get(this, "", "vif", alu_vif))
      `uvm_fatal(get_type_name(), "Failed to get interface")
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      alu_transaction req;
      seq_item_port.get_next_item(req);
      drive(req);
      seq_item_port.item_done();
    end
  endtask

  extern task drive(alu_transaction req);

endclass


task alu_driver::drive(alu_transaction req);
  req.print();
  @(negedge alu_vif.clk);
    if(!alu_vif.rst) begin
      alu_vif.a  = req.a;
      alu_vif.b  = req.b;
      alu_vif.op = req.op;
    end
    -> m_cfg.stimulus_sent_e;
endtask

`endif