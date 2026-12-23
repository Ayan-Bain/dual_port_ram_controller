# Dual-Port RAM Controller

A parameterized **true dual-port RAM** design implemented in Verilog, featuring independent memory access ports, collision detection, and arbitration for conflicting requests.

## Features

- Parameterized data width, memory depth, and address width.
- Independent read/write request interfaces for Port A and Port B.
- Concurrent access to different memory addresses.
- Write-write and read-write collision detection.
- Round-robin arbitration for write-write collisions.
- Write priority during read-write conflicts.
- Synchronous memory access and per-port completion handling.

## Architecture

```text
        Port A                 Port B
           |                      |
    +--------------+      +--------------+
    | Port A       |      | Port B       |
    | Interface    |      | Interface    |
    +--------------+      +--------------+
           |                      |
           +----------+-----------+
                      |
             +----------------+
             | Collision      |
             | Detector      |
             +----------------+
                      |
             +----------------+
             | Collision      |
             | Arbiter        |
             +----------------+
                |          |
          +----------+ +----------+
          | Memory   | | Memory   |
          | Controller| |Controller|
          | A        | | B        |
          +----------+ +----------+
                |          |
                +-----+----+
                      |
             +----------------+
             | True Dual-Port |
             | RAM            |
             +----------------+
```

## Default Configuration

| Parameter | Default |
|---|---:|
| DATA_WIDTH | 32 bits |
| DEPTH | 16 words |
| ADDR_WIDTH | 4 bits |

## Module Description

| Module | Function |
|---|---|
| `industrial_dual_port_ram_top` | Integrates all design modules |
| `port_interface` | Captures and manages incoming requests |
| `collision_detector` | Detects conflicting memory accesses |
| `collision_arbiter` | Controls port priority and access grants |
| `memory_controller` | Handles memory transactions |
| `true_dual_port_ram` | Implements the shared memory |

## Collision Handling

| Scenario | Behaviour |
|---|---|
| Write–Write, same address | Round-robin arbitration |
| Read–Write, same address | Write operation gets priority |
| Write–Read, same address | Write operation gets priority |
| Read–Read, same address | Both ports are granted |
| Different addresses | Both ports can operate concurrently |

## Verification

The testbench `industrial_ram_top_tb.v` covers:

1. Normal write operations through both ports.
2. Simultaneous writes to different addresses.
3. Write-write collision detection and arbitration.
4. Round-robin priority switching.
5. Read-write and write-read collision handling.
6. Simultaneous reads from the same address.
7. Read-data correctness.

The testbench reports individual pass/fail checks and a final verification summary.

## Project Structure

```text
.
├── CA_project.xpr
└── CA_project.srcs
    ├── constrs_1/
    ├── sim_1/
    │   └── new/
    │       └── industrial_ram_top_tb.v
    └── sources_1/
        └── new/
            ├── collision_arbiter.v
            ├── collision_detector.v
            ├── industrial_ram_top.v
            ├── memory_controller.v
            ├── port_interface.v
            └── true_dual_port_ram.v
```

## Running the Project

1. Clone the repository:
   ```bash
   git clone https://github.com/Ayan-Bain/dual_port_ram_controller.git
   ```
2. Open `CA_project.xpr` in Xilinx Vivado.
3. Set `industrial_ram_top_tb` as the simulation top.
4. Run the behavioral simulation and inspect the test results.

## Technologies

- Verilog HDL
- Xilinx Vivado
- RTL Design and Simulation

---

**Author:** 
- [Ayan Bain](https://github.com/Ayan-Bain)
- [Atul Raj](https://github.com/Atul220707)
- [Avidha Pan](https://github.com/avidha-pan)