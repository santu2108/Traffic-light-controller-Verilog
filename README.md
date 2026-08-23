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


https://chatgpt.com/backend-api/estuary/content?id=file_00000000523882088517c4b8031aeb23&ts=496514&p=fs&cid=1&sig=0466d15f1e6ec17a97bb63a1a534802742c35d59b0a82515090fe6bddbe7d414&v=0
