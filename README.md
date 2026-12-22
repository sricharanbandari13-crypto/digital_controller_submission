# Digital Controller (Simulated) — Task 02

## Deliverables
- `digital_controller.v`: synthesizable one-bit combinational Verilog module.
- `tb_digital_controller.v`: self-checking testbench, including normal, missing, invalid, and reset-priority cases.
- `practice-data-original.csv`, `data-dictionary-original.csv`, `validation-template-original.csv`: preserved supplied inputs.
- `practice-data-results.csv`: all 16 supplied rows with calculated output and pass/fail.
- `validation-results.csv`: three requested validation scenarios.
- `validation-log.txt`: summary of reference-model validation.

## Inferred behavior and assumptions
The supplied 16-row practice table is consistent with:
`output_y = (~reset) & enable & input_a & input_b`.
`reset` is treated as active-high and has priority. `enable`, `input_a`, and `input_b` are active-high. All ports are one bit; no clock is supplied, so the implementation is combinational (not sequential). `case_id` is a text identifier and is not a hardware input.

The input dictionary describes values as fictional practice values and does not specify signal timing, reset synchrony, or electrical units. The active-high interpretation and combinational implementation are inferred from the table, not explicitly stated by the brief.

## Validation and evidence
The Python reference model checks all 16 supplied rows and reports a match for each. `validation-results.csv` records:
1. Normal case: all enabling terms true, output 1.
2. Missing input: `input_a=X`, output expected/observed X under four-state logic.
3. Constraint violation: `input_a=Z` even though the documented binary-input constraint is 0/1; output resolves to X.

The Verilog testbench repeats these checks and also verifies reset priority. **No HDL simulator is installed in the execution environment used to prepare this package**, so the testbench has not been executed here. The PASS labels for X/Z cases are expected four-state logic behavior in the reference model/testbench specification, not captured simulator output. Run the testbench locally to obtain simulator console evidence.

## Reproduce
With Icarus Verilog installed:
```bash
iverilog -g2012 -o controller_sim digital_controller.v tb_digital_controller.v
vvp controller_sim
```
Expected console output includes PASS for normal, missing, invalid, and reset-priority cases, followed by `ALL TESTS PASSED`.

## Limitations
This is a small combinational practice controller only. It has no clock, state machine, timing constraints, physical design, or hardware validation. X/Z are simulation values and are not physical logic levels. No real client or personal data is used.
