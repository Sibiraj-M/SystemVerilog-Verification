# Class-based verification in SystemVerilog

[Sibiraj M · RTL & Verification Portfolio](https://github.com/Sibiraj-M/Protocol/blob/main/PORTFOLIO.md) · [LinkedIn](https://www.linkedin.com/in/sibirajmuhunthan/)

The [half-adder](01.Half_Adder) example follows a transaction from randomized inputs to a scoreboard verdict. The small DUT makes it easy to check the verification logic by hand.

## Follow one transaction

1. The [generator](01.Half_Adder/04.Generator.sv) randomizes the inputs and puts a transaction into a mailbox.
2. The [driver](01.Half_Adder/05.Driver.sv) applies the inputs through the [interface](01.Half_Adder/02.Interface.sv).
3. The [monitor](01.Half_Adder/06.Monitor.sv) samples the signals and passes the observed values to the [scoreboard](01.Half_Adder/07.Scoreboard.sv).
4. The scoreboard checks both `sum == (a ^ b)` and `carry == (a & b)`.

The [saved transcript](01.Half_Adder/11.Output) shows five passing checks. For example, when both inputs are 1, the monitor reports sum 0 and carry 1. Random inputs can repeat, so five checks alone do not establish exhaustive coverage.

## Run the half-adder in Questa

Run in Bash from the repository root. The copies below match the case-sensitive include names used by the testbench.

```bash
work=$(mktemp -d)
cd 01.Half_Adder
cp 02.Interface.sv "$work/interface.sv"
cp 03.Transaction.sv "$work/transaction.sv"
cp 04.Generator.sv "$work/Generator.sv"
cp 05.Driver.sv "$work/driver.sv"
cp 06.Monitor.sv "$work/monitor.sv"
cp 07.Scoreboard.sv "$work/scoreboard.sv"
cp 08.Environment.sv "$work/ENVIRONMENT.sv"
cp 09.Test.sv "$work/test.sv"
cp 01.Design.sv 10.Testbench.sv "$work/"
(cd "$work" && vlib work && vlog -sv 01.Design.sv 10.Testbench.sv &&
  vsim -c testbench -do 'run -all; quit -f')
```

## Full-adder status

The [full-adder example](02.Full_adder) currently contains the design, interface, transaction, generator and driver. The monitor, scoreboard and top-level testbench are still pending.

[SystemVerilog language examples](https://github.com/Sibiraj-M/SystemVerilog) · [Protocol RTL](https://github.com/Sibiraj-M/Protocol)
