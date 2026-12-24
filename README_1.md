# Digital Controller – SWYNEX VLSI Design Internship

## 1. Project Overview

This project implements a digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship.

The design uses synchronous sequential logic to control a registered output based on reset, enable, and two input signals.

## 2. Project Objective

- Specify the functional behavior of the digital controller.
- Develop a truth table.
- Define clock and reset assumptions.
- Implement the design using Verilog HDL.
- Verify the functionality using a testbench.
- Document validation results and simulation evidence.

## 3. Design Specifications

### Input Signals

| Signal | Description |
|---|---|
| `clk` | Clock input |
| `reset` | Active-high synchronous reset |
| `enable` | Active-high enable signal |
| `in_a` | First data input |
| `in_b` | Second data input |

### Output Signal

| Signal | Description |
|---|---|
| `exp_out` | Registered output |

## 4. Functional Description

The controller operates on the positive edge of the clock.

1. When reset is HIGH, the output becomes LOW.
2. When reset is LOW and enable is LOW, the output becomes LOW.
3. When reset is LOW and enable is HIGH, the output is the logical AND of `in_a` and `in_b`.

Reset has the highest priority.

## 5. Tools and Technologies

- **HDL:** Verilog
- **Simulation Tool:** QuestaSim 10.7c
- **Code Editor:** Visual Studio Code
- **Version Control:** Git and GitHub

## 6. Verification

A self-checking Verilog testbench was developed to verify the controller.

The following test cases were executed:

| Test ID | Test Description | Expected Output |
|---|---|---|
| T01 | Reset priority | 0 |
| T02 | Enable disabled | 0 |
| T03 | Both inputs HIGH | 1 |
| T04 | One input LOW | 0 |

### Simulation Results

- Total test cases: 4
- Passed: 4
- Failed: 0

All four test cases passed in QuestaSim simulation.

## 7. Repository Structure

```text
SWYNEX-Specify-logic/
│
├── README.md
├── LICENSE
├── .gitignore
├── task_1.v
├── task1_tb.v
│
├── Documentation/
│   ├── README.md
│   ├── truth_table.md
│   └── clock_reset_assumptions.md
│
├── Validation/
│   └── validation_results.csv
│
└── Evidence/
    ├── 01_RTL_compilation.png
    ├── 02_testbench_simulation.png
    ├── 03_waveform.png
    ├── 04_github_repository.png
    ├── 05_rtl_source.png
    └── validation_results_task1.png
```

## 8. How to Run the Simulation

Compile the RTL and testbench files using QuestaSim:

```tcl
vlog task_1.v
vlog task1_tb.v
```

Load the testbench:

```tcl
vsim work.digital_controller_tb
```

Run the simulation:

```tcl
run -all
```

The Transcript displays individual PASS/FAIL results and the final validation summary.

## 9. Assumptions and Limitations

- The design uses a single positive-edge-triggered clock.
- Reset is synchronous and active-high.
- Enable is active-high.
- Inputs are assumed to be stable around the active clock edge.
- No specific clock frequency is defined.
- No asynchronous reset or input synchronization circuitry is implemented.
- Physical implementation and timing closure are outside the scope of this task.

## 10. Conclusion

The digital controller was implemented using Verilog HDL and functionally verified through QuestaSim simulation. The truth table, clock/reset assumptions, validation results, and supporting evidence are included in this repository as part of the SWYNEX VLSI Design Internship submission.