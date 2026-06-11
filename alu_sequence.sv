`ifndef ALU_SEQUENCE_SVH

`define ALU_SEQUENCE_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "alu_transaction.sv"

class alu_sequence extends uvm_sequence #(alu_transaction);

  `uvm_object_utils(alu_sequence)

  function new(string name = "alu_sequence");
    super.new(name);
  endfunction

  task body();
    alu_transaction req;

    repeat(5) begin
      req = alu_transaction::type_id::create("req");
      
      start_item(req);
      assert(req.randomize());
      `uvm_info(get_type_name(), {"DATA RANDOMIZED:", req.sprint()}, UVM_LOW);  //sprint() as it returns a string rather than display thats
                                                                                // why print not working if concatenated with string
      finish_item(req);

      ///// OTHER STYLES /////
      /* `uvm_do(req);
         `uvm_do_with(req, {a == 'd10;})
         `uvm_info(get_type_name(), {"DATA RANDOMIZED:", req.sprint()}, UVM_LOW);  //TO TOGGLE THE SEVERITY TO HIGH
      */

    end
  endtask

endclass

`endif