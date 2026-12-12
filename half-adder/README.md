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

Intentional-bug exercise completed with guidance on December 12, 2026: the student confirmed a failing run after replacing XOR (^) with OR (|), then confirmed all four checks passed after restoring XOR. These follow-up runs were student-reported, not independently observed or supplied as screenshots. OR differs from XOR when both inputs are 1: it incorrectly produces sum=1 instead of sum=0. The circuit committed here retains XOR.

Topic 2 (guided half-adder simulation and verification) is complete. Next topic: a 2:1 multiplexer and its eight input/select combinations. Independent design and testbench writing remain skills to develop. No FPGA or fabricated chip implementation is claimed.
