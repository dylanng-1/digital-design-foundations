# Half-adder: guided learning exercise

Combinational circuit: sum = a XOR b; carry = a AND b.

## Files and running

- half_adder.v: circuit.
- half_adder_tb.v: reconstructed guided testbench; top module is top_module.

Open https://hdlbits.01xz.net/wiki/Iverilog and paste both files together into its editor, then run the simulation. No clock is needed. The #1 delay lets outputs settle before each check. $finish ends simulation.

## Observed results — December 12, 2026

The student's supplied HDLBits screenshot shows:

```text
PASS: a=0 b=0
PASS: a=0 b=1
PASS: a=1 b=0
PASS: a=1 b=1
```

All four binary input combinations passed. This is a transcription of the observed PASS lines, not an exported complete log. HDLBits' separate '0 out of 0 samples' message is not the evidence for these custom tests.

## Learning and limitations

Created with tutor assistance. Earlier missing semicolons caused syntax errors. A missing half_adder module caused an elaboration error; including both modules fixed it. The reconstructed testbench was provided after the earlier code was lost.

Intentional-bug exercise remains pending: replace XOR (^) with OR (|), confirm the 11 case fails, then restore XOR and rerun all four checks. No FPGA or fabricated chip implementation is claimed.
