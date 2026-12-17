# Class-based verification in SystemVerilog

[Sibiraj M · RTL & Verification Portfolio](https://github.com/Sibiraj-M/Protocol/blob/main/PORTFOLIO.md) · [LinkedIn](https://www.linkedin.com/in/sibirajmuhunthan/)

The [half-adder](01.Half_Adder) example follows a transaction from randomized inputs to a scoreboard verdict. The small DUT makes it easy to check the verification logic by hand.

## Follow one transaction

1. The [generator](01.Half_Adder/04.Generator.sv) randomizes the inputs and puts a transaction into a mailbox.
2. The [driver](01.Half_Adder/05.Driver.sv) applies the inputs through the [interface](01.Half_Adder/02.Interface.sv).
3. The [monitor](01.Half_Adder/06.Monitor.sv) samples the signals and passes the observed values to the [scoreboard](01.Half_Adder/07.Scoreboard.sv).
4. The scoreboard checks both `sum == (a ^ b)` and `carry == (a & b)`.

The [saved transcript](01.Half_Adder/11.Output) shows five passing checks. For example, when both inputs are 1, the monitor reports sum 0 and carry 1. Random inputs can repeat, so five checks alone do not establish exhaustive coverage.

## Exhaustive full-adder test

The [standalone testbench](02.Full_adder/06.Exhaustive_tb.sv) checks all eight combinations of A, B and carry in against a two-bit arithmetic sum. The class-based full-adder files are separate work in progress.

## Reproduce both simulations

Use Bash, Verilator 5.054, Make and a C++ compiler. From the repository root run

```bash
bash run.sh
```

The [runner](run.sh) builds each test in a temporary directory and checks for its PASS line. A mismatch terminates the simulation. The half-adder generates five random transactions. Each transaction gets a fresh object so later randomization cannot change a queued item.

| Top module | Recorded local result |
| --- | --- |
| `testbench` | PASS · 5 randomized checks |
| `full_adder_tb` | PASS · all 8 input combinations |

