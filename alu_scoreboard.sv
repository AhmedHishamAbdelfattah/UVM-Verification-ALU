`ifndef ALU_SCOREBOARD_SVH
`define ALU_SCOREBOARD_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_transaction.sv"

class alu_scoreboard extends uvm_scoreboard;

  uvm_analysis_export #(alu_transaction) analysis_export;
  uvm_tlm_analysis_fifo #(alu_transaction) fifo;

  int error_count, pass_count;
  logic [3:0] expected;

  virtual alu_if alu_vif;

  `uvm_component_utils(alu_scoreboard)

  function new(string name = "alu_scoreboard" , uvm_component parent);
    super.new(name,parent);
    error_count = 0;
    pass_count = 0;
    analysis_export = new("analysis_export", this);
    fifo = new("fifo", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info(get_type_name(), "alu scoreboard build phase", UVM_LOW)

    //if(!uvm_config_db #(virtual alu_if)::get(this, "", "vif", alu_vif)) //WILL FAIL TO GET AS LONG AS THE PRIVILAGE IS SET TO AGENT.* not FOR ENV
    //  `uvm_fatal(get_type_name(), "Failed to get interface")
  endfunction

  function void connect_phase(uvm_phase phase);
    analysis_export.connect(fifo.analysis_export);
  endfunction

task run_phase(uvm_phase phase);
    alu_transaction tr;
    forever begin
      fifo.get(tr);
      case (tr.op)
        2'b00   : expected = tr.a + tr.b;
        2'b01   : expected = tr.a - tr.b;
        2'b10   : expected = tr.a & tr.b;
        2'b11   : expected = tr.a | tr.b;
        default : expected = 0          ;   //Reset case in case of x inputs
      endcase

      if (tr.result !== expected) begin
        `uvm_error(get_type_name(), $sformatf("Mismatch: a=%0d b=%0d op=%0d => result=%0d expected=%0d",tr.a,tr.b,tr.op,tr.result,expected));
        error_count++;
      end else begin
        `uvm_info(get_type_name(), "Result matches expected output", UVM_LOW);
        pass_count++;
      end
    end
  endtask

  function void extract_phase(uvm_phase phase);
    `uvm_info("ERROR_COUNT", $sformatf("error count = %d", error_count), UVM_LOW)
    `uvm_info("PASS_COUNT", $sformatf("pass count = %d", pass_count), UVM_LOW)
  endfunction

endclass

`endif