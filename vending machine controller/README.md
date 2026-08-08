# Vending Machine Controller Using Verilog

## 📌 Project Overview

This project implements a **Vending Machine Controller** using Verilog HDL.

The controller is designed using a **Finite State Machine (FSM)**. It accepts ₹5 and ₹10 coins and dispenses an item when the inserted amount reaches or exceeds the product price.

### Product Price

**₹15**

### Accepted Coins

* ₹5
* ₹10

### Outputs

* `dispense` – indicates that the product should be dispensed
* `change` – indicates that ₹5 change should be returned

## 🔹 Features

* FSM-based design
* Accepts ₹5 and ₹10 coins
* Product price is ₹15
* Supports multiple coin combinations
* Detects overpayment
* Provides ₹5 change for ₹20 input
* Includes a Verilog testbench
* Supports waveform simulation

## 🔹 FSM States

| State | Meaning      |
| ----- | ------------ |
| `S0`  | ₹0 inserted  |
| `S5`  | ₹5 inserted  |
| `S10` | ₹10 inserted |

The state represents the amount currently accumulated.

## 🔹 State Transitions

### From S0

| Coin    | Next State |
| ------- | ---------- |
| No coin | S0         |
| ₹5      | S5         |
| ₹10     | S10        |

### From S5

| Coin    | Next State |
| ------- | ---------- |
| No coin | S5         |
| ₹5      | S10        |
| ₹10     | Dispense   |

### From S10

| Coin    | Next State           |
| ------- | -------------------- |
| No coin | S10                  |
| ₹5      | Dispense             |
| ₹10     | Dispense + ₹5 Change |

## 📊 Example Transactions

### Example 1

```text
₹5 + ₹10 = ₹15
```

Result:

```text
dispense = 1
change   = 0
```

### Example 2

```text
₹10 + ₹5 = ₹15
```

Result:

```text
dispense = 1
change   = 0
```

### Example 3

```text
₹10 + ₹10 = ₹20
```

Since the product costs ₹15:

```text
₹20 - ₹15 = ₹5
```

Result:

```text
dispense = 1
change   = 1
```

### Example 4

```text
₹5 + ₹5 + ₹5 = ₹15
```

Result:

```text
dispense = 1
change   = 0
```

## 📂 Project Structure

```text
vending-machine-verilog/
│
├── README.md
│
├── src/
│   └── vending_machine.v
│
├── testbench/
│   └── tb_vending_machine.v
│
└── simulation/
    └── waveform.png
```

## 💻 Design

The main Verilog design is located at:

```text
src/vending_machine.v
```

The design uses a finite state machine to track the amount inserted.

The state sequence can be represented as:

```text
S0 → S5 → S10 → DISPENSE
```

depending on the inserted coins.

## 🧪 Testbench

The testbench is located at:

```text
testbench/tb_vending_machine.v
```

The testbench verifies:

1. ₹5 + ₹10
2. ₹10 + ₹5
3. ₹10 + ₹10
4. ₹5 + ₹5 + ₹5

It also generates a VCD file for waveform analysis.

## ▶️ Simulation Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o vending_sim src/vending_machine.v testbench/tb_vending_machine.v
```

Run the simulation:

```bash
vvp vending_sim
```

The simulation generates:

```text
vending_machine.vcd
```

## 📈 View Waveform Using GTKWave

Open the generated VCD file:

```bash
gtkwave vending_machine.vcd
```

Add the following signals:

```text
clk
rst
coin_5
coin_10
dispense
change
```

Take a screenshot of the waveform and save it as:

```text
simulation/waveform.png
```

## 📋 Expected Results

| Transaction  | Expected Result      |
| ------------ | -------------------- |
| ₹5 + ₹10     | Dispense             |
| ₹10 + ₹5     | Dispense             |
| ₹10 + ₹10    | Dispense + ₹5 Change |
| ₹5 + ₹5 + ₹5 | Dispense             |

## 🎯 Applications

Vending machine controllers demonstrate concepts used in:

* Automated payment systems
* Ticket machines
* Parking machines
* Self-service kiosks
* Embedded systems
* FSM-based digital controllers

## 📚 Learning Outcomes

This project demonstrates:

* Finite State Machines
* Sequential logic
* Combinational logic
* Verilog HDL
* State transition design
* Testbench development
* Digital simulation
* GTKWave waveform analysis
* GitHub project organization

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 👩‍💻 Author

**Honey Praveena**

## 📄 License

This project is created for educational and academic purposes.
