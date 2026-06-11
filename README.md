# UVM Verification of an Arithmetic Logic Unit (ALU)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![SystemVerilog](https://img.shields.io/badge/Language-SystemVerilog-blue.svg)](https://www.accellera.org/downloads/standards/vmm-uvm)
[![UVM](https://img.shields.io/badge/Methodology-UVM%201.2-orange.svg)](https://www.accellera.org/community/uvm)

This repository contains a robust, scalable, and fully functional **Universal Verification Methodology (UVM)** testbench architecture designed to verify a parameterized **Arithmetic Logic Unit (ALU)**. 

The primary goal of this project is to achieve 100% functional and code coverage by thoroughly testing the ALU against a golden reference model using constrained-random stimulus and directed test cases.

---

## 📌 Features
* **Constrained-Random Testing:** Automated generation of random instructions, operands, and edge cases (e.g., overflow, divide-by-zero).
* **Predictive Scoreboard:** Built-in TLM-based scoreboard with a behavioral reference model to validate DUT outputs clock-accurately.
* **Functional Coverage:** Explicit covergroups tracking ALU opcodes, operand boundaries (min, max, zero), and transition coverage.
* **Layered Architecture:** Follows standard UVM practices (Sequences -> Sequencer -> Driver -> Monitor -> Scoreboard).
* **Configurable Environment:** Supports dynamic modifications via `uvm_config_db`.

---

## 🏗️ Testbench Architecture

The verification environment is structured as a standard UVM layered testbench:

```text
+-----------------------------------------------------------------------+
|                                 UVM_TEST                              |
|  +-----------------------------------------------------------------+  |
|  |                             UVM_ENV                             |  |
|  |  +--------------------+   +-----------------+   +------------+  |  |
|  |  |     UVM_AGENT      |   |  UVM_SCOREBOARD |   | UVM_COV    |  |  |
|  |  |                    |   |                 |   | (Subscriber|  |  |
|  |  | +----------------+ |   |  +------------+ |   +------------+  |  |
|  |  | |  uvm_sequencer | |   Ref Model |  |  | |                   |  |
|  |  | +--------+-------+ |   |  +------------+ |                   |  |
|  |  |          |         |   |                 |                   |  |
|  |  | +--------v-------+ |   |                 |                   |  |
|  |  | |   uvm_driver   | |   |                 |                   |  |
|  |  | +--------+-------+ |   |                 |                   |  |
|  |  |          |         |   |                 |                   |  |
|  |  | +--------v-------+ |   |                 |                   |  |
|  |  | |   uvm_monitor  |----->                 |                   |  |
|  |  | +--------+-------+ |   |                 |                   |  |
|  |  +----------|---------+   +-----------------+                   |  |
|  +-------------|---------------------------------------------------+  |
+----------------|------------------------------------------------------+
                 |
  +--------------v------------------------------------------------------+
  |                        Virtual Interface (vif)                      |
  +------------------------------+--------------------------------------+
                                 |
  +------------------------------v--------------------------------------+
  |                          ALU DUT (Design)                           |
  +---------------------------------------------------------------------+
