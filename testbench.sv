`include "alu_if.sv"
`include "alu_pkg.sv"
`include "uvm_macros.svh"
import uvm_pkg::*;
import alu_pkg::*;

module top;

  alu_if alu_vif();

  alu DUT(
    .clk    (alu_vif.clk),
    .rst    (alu_vif.rst),
    .a      (alu_vif.a)  ,
    .b      (alu_vif.b)  ,
    .op     (alu_vif.op) ,
    .result (alu_vif.result)
  );

  initial begin
    alu_vif.clk = 0;
    forever begin
      #2ns alu_vif.clk = ~alu_vif.clk;
    end
  end

  initial begin
    alu_vif.rst = 1;
    #2ns;
    alu_vif.rst = 0;
  end

  initial begin
    uvm_config_db #(uvm_active_passive_enum)::set(null, "uvm_test_top.env.agt", "is_active", UVM_ACTIVE);  //TODO::PRACTICE PASSIVE
    uvm_config_db #(virtual alu_if)::set(null, "uvm_test_top.env.agt.*", "vif", alu_vif);
    run_test("alu_test");
  end

endmodule 