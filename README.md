# Predicated Pipelined RISC Processor

A 32-bit simplified predicated RISC processor implemented in Verilog as part of a Computer Architecture project. The processor supports a five-stage pipeline and includes datapath and control-path components for instruction fetch, decode, execute, memory access, and write-back.

## Overview

This project implements and verifies a simplified predicated RISC processor with:

- 32-bit instruction and word size
- 32 general-purpose registers
- Predicated execution using a predicate register `Rp`
- Separate instruction and data memories
- Five-stage pipelined architecture
- Hazard detection and forwarding support
- Stall and kill control logic
- Simulation-based verification using test programs and waveform analysis

## Supported Instruction Types

The processor supports:

- **R-Type** instructions
- **I-Type** instructions
- **J-Type** instructions

### Implemented Instructions
- `ADD`
- `SUB`
- `OR`
- `NOR`
- `AND`
- `ADDI`
- `ORI`
- `NORI`
- `ANDI`
- `LW`
- `SW`
- `J`
- `CALL`
- `JR`

## Predicated Execution

Each instruction includes a predicate register `Rp`.

- If `Reg[Rp] != 0`, the instruction executes
- If `Reg[Rp] == 0`, the instruction is suppressed
- Using `R0` as `Rp` allows unconditional execution

## Architecture

The design is organized into the following pipeline stages:

1. **Fetch**
2. **Decode**
3. **Execute**
4. **Memory**
5. **Write Back**

Main modules include:

- `PipelinedProcessor.v`
- `Fetch.v`
- `Decode.v`
- `Execution.v`
- `Memory.v`
- `control_Unit.v`
- `Hazard_ControlUnit.v`
- `ForwardingUnit.v`
- `StallUnit.v`
- `PredicateComparator.v`
- `RegisterFile.v`
- `InstructionsMemory.v`
- `DataMemory.v`
- Pipeline buffers:
  - `IF_ID.v`
  - `ID_EX.v`
  - `EX_MEM.v`
  - `MEM_WB.v`

## Project Files

- `PipelinedProcessor.v` – top-level processor design
- `ArchReport.pdf` – project report
- `Project-2--Fall-2025-2026.pdf` – original project specification
- `InstructionMemoryFile.dat` – instruction memory contents
- `DataMemoryFile.dat` – data memory contents
- `wave.asdb` – simulation waveform database
- `ArchProj.aws` – waveform/session-related file

## Features

- Modular RTL design in Verilog
- Separate datapath and control-path design
- Predicate-based instruction execution
- Hazard detection and forwarding logic
- Stall injection for load-use hazards
- Kill/flush support for control flow instructions
- Test programs for arithmetic, logic, memory, predication, and control flow

## How to Run

1. Open the project in your Verilog simulator.
2. Make sure memory initialization files are in the correct working directory:
   - `InstructionMemoryFile.dat`
   - `DataMemoryFile.dat`
3. Compile all Verilog modules.
4. Set `PipelinedProcessor.v` as the top module.
5. Run simulation and inspect waveforms/output.

## Verification

The processor was verified through simulation using multiple test programs that cover:

- Arithmetic and logic operations
- Immediate instructions
- Memory access
- Predicated execution
- Jump and control-flow behavior
- Function call and return using `CALL` and `JR`

## Course Context

This project was developed for a Computer Architecture course project focused on designing and verifying a simplified predicated RISC processor in Verilog.

## Authors

 - Anis DarHammouda
 - Ahmad Salameh
 - Fadi Hammouda

## Notes

This repository contains academic project work uploaded for portfolio and learning purposes.