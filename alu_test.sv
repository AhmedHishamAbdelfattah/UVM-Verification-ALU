`ifndef ALU_TEST_SVH
`define ALU_TEST_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_env.sv"
`include "alu_sequence.sv"
`include "common_cfg.sv"

class alu_test extends uvm_test;

  common_cfg    m_cfg;
  alu_env       env  ;
  alu_sequence  seq  ;

  `uvm_component_utils(alu_test)

  function new(string name = "alu_test" , uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env   = alu_env::type_id::create("env", this);
    seq   = alu_sequence::type_id::create("seq");
    m_cfg = common_cfg::type_id::create("m_cfg");
    `uvm_info(get_type_name(), "alu test build phase", UVM_LOW)

    uvm_config_db#(common_cfg)::set(this, "*", "m_cfg", m_cfg);

  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    fork
      begin
        seq.start(env.agt.sqr);
        #10ns;
      end
      begin
        `uvm_info(get_type_name(), "starting alu_sequence", UVM_LOW)
      end
    join
    phase.drop_objection(this);
  endtask

endclass

`endif