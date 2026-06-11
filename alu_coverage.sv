`ifndef ALU_COVERAGE_SVH
`define ALU_COVERAGE_SVH

`include "alu_transaction.sv"

class alu_coverage extends uvm_component;
  `uvm_component_utils(alu_coverage)

  uvm_analysis_export #(alu_transaction) analysis_export;
  uvm_tlm_analysis_fifo #(alu_transaction) fifo;

  covergroup alu_cg;
    coverpoint tr.a;
    coverpoint tr.b;
    coverpoint tr.op;
    cross tr.a, tr.b, tr.op;
  endgroup

  alu_transaction tr;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    alu_cg = new();
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    analysis_export = new("analysis_export", this);
    fifo = new("fifo", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    analysis_export.connect(fifo.analysis_export);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      fifo.get(tr);
      alu_cg.sample();
    end
  endtask
endclass

`endif