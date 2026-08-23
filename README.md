# Traffic-light-controller-Verilog
A simple Traffic Light Controller designed using Verilog HDL and a Finite State Machine (FSM), implementing RED, GREEN, and YELLOW state transitions.
# Traffic Light Controller using Verilog

## Overview

This project implements a simple Traffic Light Controller using Verilog HDL.

The design is based on a Finite State Machine (FSM) with three states:

- RED
- GREEN
- YELLOW

The traffic lights follow this sequence:

RED → GREEN → YELLOW → RED

The sequence repeats continuously.

---

## Working

The controller changes its state on every positive edge of the clock.

When the reset signal is active, the controller goes to the RED state.

After reset is released, the state transitions are:

```text
RED → GREEN → YELLOW → RED






<img width="1774" height="887" alt="image" src="https://github.com/user-attachments/assets/f8d938c2-3634-471a-9012-e95a5bb6a95a" />

