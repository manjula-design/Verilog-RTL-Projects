# Verilog RTL Design Projects

A collection of behavioral Verilog HDL designs, testbenches, and synthesized hardware schematics built while exploring digital and mixed-signal VLSI fundamentals.

## Featured Project: 4-Bit SAR ADC Digital Controller
A Successive Approximation Register (SAR) Analog-to-Digital Converter digital control block implemented using a shift-register mask algorithm in behavioral Verilog.

### How It Works
- **Binary Search Logic:** On every rising clock edge, a 4-bit pointer (`mask`) tests each bit sequentially from MSB (`1000`) down to LSB (`0001`).
- **Comparator Feedback:** Evaluates `comp_in` to either retain the current guessed bit or clear it before shifting to the next bit.
- **Completion Flag:** Asserts the `done` signal once all 4 bits have converged on the digital equivalent of the analog input.

### Synthesized Hardware Schematic
![4-Bit SAR ADC Synthesized Circuit](sar_schematic.png)
*(Synthesized using Yosys / DigitalJS Online showing inferred D flip-flops, multiplexers, and control logic)*

---

## Repository Contents
- `sar_adc.v` — Behavioral RTL module for the 4-bit SAR ADC controller.
- `sar_adc_tb.v` — Self-checking testbench simulating comparator feedback and clock cycles.
- `Screenshot 2026-12-15225055.png` — Gate/RTL-level synthesized schematic diagram.

## Tools & Simulation Workflow
- **Editor & Compiler:** VS Code with Icarus Verilog (`iverilog` / `vvp`)
- **Synthesis & Visualization:** DigitalJS Online (Yosys netlist viewer)

### Running the Simulation Locally
```bash
iverilog -o sar_sim.vvp sar_adc.v simple_sar_4bit_tb.v
vvp sar_sim.vvp
```
