`ifndef ALU_ENV_SVH
`define ALU_ENV_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_agent.sv"
`include "alu_scoreboard.sv"
`include "alu_coverage.sv"

class alu_env extends uvm_env;

  common_cfg     m_cfg;

  alu_agent      agt  ;
  alu_scoreboard scb  ;
  alu_coverage   cov  ;

  `uvm_component_utils(alu_env)

  function new(string name = "alu_env" , uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agt = alu_agent::type_id::create("agt", this);
    scb = alu_scoreboard::type_id::create("scb", this);
    cov = alu_coverage::type_id::create("cov", this);
    `uvm_info(get_type_name(), "alu environment build phase", UVM_LOW)

    uvm_config_db#(common_cfg)::get(this, "", "m_cfg", m_cfg);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agt.drv.m_cfg = m_cfg;
    agt.mon.m_cfg = m_cfg;
    agt.mon.ap.connect(scb.analysis_export);
    agt.mon.ap.connect(cov.analysis_export);
    `uvm_info(get_type_name(), "alu env connect phase", UVM_LOW)
  endfunction

endclass

`endif