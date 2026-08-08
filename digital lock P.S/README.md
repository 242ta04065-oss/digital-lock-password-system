# Digital Lock / Password System using Verilog

## Overview

The Digital Lock / Password System is a Verilog-based security system that unlocks access only when the correct password is entered.

This project uses a Finite State Machine (FSM) to verify a 4-digit password. If the entered password matches the predefined password, the system generates an unlock signal. An incorrect password keeps the system locked.

## Features

- 4-digit password verification
- FSM-based design
- Lock and unlock functionality
- Reset functionality
- Wrong password detection
- Synthesizable Verilog code
- Testbench included
- Simulation waveform included

## Default Password

The predefined password is:

```text
1 - 2 - 3 - 4
```

## Inputs

| Signal | Description |
|--------|-------------|
| `clk` | System clock |
| `rst` | Active-high reset |
| `digit` | 4-bit password digit |
| `enter` | Indicates that a digit is entered |

## Outputs

| Signal | Description |
|--------|-------------|
| `unlocked` | HIGH when correct password is entered |
| `wrong` | HIGH when incorrect password is entered |

## Working Principle

The system checks the entered digits one by one.

```text
Start
  |
  ▼
Enter 1
  |
  ▼
Enter 2
  |
  ▼
Enter 3
  |
  ▼
Enter 4
  |
  ▼
Correct Password?
  |
  ├── YES ──► UNLOCK
  |
  └── NO ───► LOCK / WRONG
```

## Password Sequence

```text
Correct: 1 → 2 → 3 → 4 → UNLOCK
```

Any incorrect digit causes the system to return to the initial locked state.

## Files

- `digital_lock.v` - RTL design
- `digital_lock_tb.v` - Testbench
- `simulation/` - Simulation output and waveform

## Tools Used

- Verilog HDL
- ModelSim
- Vivado Simulator
- Icarus Verilog
- GTKWave

## Applications

- Electronic Door Locks
- Security Systems
- ATM Security
- Access Control Systems
- Embedded Systems
- Digital Security Applications

## Expected Result

### Correct Password

```text
Input: 1
Input: 2
Input: 3
Input: 4

Unlocked = 1
Wrong    = 0
```

### Incorrect Password

```text
Input: 1
Input: 2
Input: 5

Unlocked = 0
Wrong    = 1
```

## Conclusion

This project demonstrates password verification using an FSM in Verilog HDL. It provides a simple example of how digital logic can be used to implement an electronic security and access-control system.