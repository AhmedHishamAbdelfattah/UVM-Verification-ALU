`ifndef ALU_MONITOR_SVH
`define ALU_MONITOR_SVH

`include "uvm_macros.svh"
import uvm_pkg::*; 

`include "alu_transaction.sv" 
`include "common_cfg.sv"

class alu_monitor extends uvm_monitor;

  common_cfg     m_cfg; 
  virtual alu_if alu_vif;
  uvm_analysis_port #(alu_transaction) ap;

  `uvm_component_utils(alu_monitor)

  function new(string name = "alu_monitor" , uvm_component parent);
    super.new(name, parent);
  endfunction 

  function void build_phase (uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap", this); 
    `uvm_info(get_type_name(), "alu_monitor_build_phase_is_here", UVM_LOW)
    
    if(!uvm_config_db #(virtual alu_if)::get(this, "", "vif", alu_vif))
      `uvm_fatal(get_type_name(), "Failed to get interface")
  endfunction

  task run_phase(uvm_phase phase);
    `uvm_info(get_type_name(), "Entered Run Phase", UVM_LOW)

    forever begin
      alu_transaction tr = alu_transaction::type_id::create("tr");

      // 1. Wait for the driver to apply the new inputs to the pins
      @(m_cfg.stimulus_sent_e); 
      
      // Capture the inputs immediately while they are valid
      tr.a  = alu_vif.a;
      tr.b  = alu_vif.b;
      tr.op = alu_vif.op;
      
      // 2. Wait for the rising edge of the clock where the DUT processes the math
      @(posedge alu_vif.clk);
      
      // 3. Add a minor delta/step delay to allow the DUT pins to settle stable 
      //    and avoid a simulation sampling race condition
      #1ns; 
      
      // Now sample the fresh, updated result!
      tr.result = alu_vif.result;
      
      // 4. Send the complete transaction to the scoreboard
      ap.write(tr);
      
      `uvm_info(get_type_name(), $sformatf("monitored result = %d", tr.result), UVM_LOW)
    end
  endtask

endclass 

`endif