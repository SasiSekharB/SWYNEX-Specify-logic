
Clock and Reset Assumptions

1. Clock Assumptions

- The design operates using a single clock signal named `clk`.
- The circuit is positive-edge triggered.
- All sequential operations take place at the rising edge of the clock.
- Input signals are assumed to be stable around the active clock edge.
- The clock is assumed to be a continuous periodic digital signal.
- No specific operating frequency is imposed on the RTL design.

2. Reset Assumptions

- Reset is active-high.
- Reset is synchronous.
- The reset operation is checked only at the positive edge of the clock.
- When reset is HIGH at the positive clock edge, the output `exp_out` is assigned logic LOW (0).
- Reset has the highest priority over the enable signal.
- When reset is LOW, normal controller operation is permitted.

3. Enable Assumptions

- The enable signal is active-high.
- When enable is LOW, the output is assigned logic LOW.
- When enable is HIGH and reset is LOW, the output is determined by the logical AND operation of `in_a` and `in_b`.

4. Output Assumptions

- The output `exp_out` is a single-bit registered signal.
- The output is updated only at the positive edge of the clock.
- The output does not change immediately when an input changes between clock edges.
- The output reflects the sampled input and control conditions at the active clock edge.

5. Limitations

- The design supports only single-bit input and output signals.
- Asynchronous reset is not implemented.
- No clock frequency or timing constraints are specified.
- No metastability protection or input synchronization circuitry is included.
- The design has not been evaluated for physical implementation or timing closure.

6. Simulation Environment

- HDL: Verilog
- Simulator: QuestaSim 10.7c
- Verification method: RTL simulation using a Verilog testbench

These assumptions define the operating conditions used for the Digital Controller RTL implementation and its functional simulation.
