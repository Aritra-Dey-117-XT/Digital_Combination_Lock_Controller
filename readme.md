
# Digital Combination Lock Controller

A modular digital combination lock controller designed using **Verilog HDL**, featuring FSM-based password authentication, password verification, failed-attempt tracking, configurable unlock timing, and automatic lockout protection.

## Features
- FSM-based authentication control
- 16-bit password storage and verification
- Failed-attempt tracking
- Lockout after three consecutive incorrect attempts
- Configurable unlock timer
- Active-low asynchronous reset

## FSM States
- **LOCKED:** Waits for password input.
- **CHECK:** Verifies the entered password.
- **UNLOCKED:** Grants access for a configured duration (10 cycles).
- **LOCKOUT:** Restricts access after repeated failed attempts (until reset).

## Simulation
- **HDL:** Verilog
- **Simulator:** ModelSim
- **Testbench:** DCLC_TB.v

Simulation waveforms, logs, and scripts are available in the `simulation/` directory.

## Tools & Technologies
Verilog HDL | RTL Design | FSM | ModelSim | Digital Logic Design
